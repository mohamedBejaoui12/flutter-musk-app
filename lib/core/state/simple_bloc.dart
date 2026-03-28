import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart' as p;
import 'package:provider/single_child_widget.dart';

export 'package:provider/provider.dart' show ReadContext, SelectContext, WatchContext;

abstract class StateHolder<S> {
  S get state;
}

abstract class SimpleBloc<S, E> extends ChangeNotifier implements StateHolder<S> {
  SimpleBloc(this._state);

  S _state;

  @override
  S get state => _state;

  @protected
  void emit(S newState) {
    _state = newState;
    notifyListeners();
  }

  Future<void> add(E event);
}

class BlocProvider<T extends ChangeNotifier> extends p.ChangeNotifierProvider<T> {
  BlocProvider({
    super.key,
    required p.Create<T> create,
    super.child,
  }) : super(create: create);
}

class MultiBlocProvider extends p.MultiProvider {
  MultiBlocProvider({
    super.key,
    required List<SingleChildWidget> providers,
    required Widget child,
  }) : super(providers: providers, child: child);
}

typedef BlocWidgetBuilder<S> = Widget Function(BuildContext context, S state);
typedef BlocWidgetListener<S> = void Function(BuildContext context, S state);
typedef BlocCondition<S> = bool Function(S previous, S current);

class BlocBuilder<B extends ChangeNotifier, S> extends StatelessWidget {
  const BlocBuilder({
    super.key,
    required this.builder,
  });

  final BlocWidgetBuilder<S> builder;

  @override
  Widget build(BuildContext context) {
    final bloc = p.Provider.of<B>(context);
    final stateHolder = bloc as StateHolder<S>;
    return builder(context, stateHolder.state);
  }
}

abstract class BlocListenerSingleChildWidget {
  Widget withChild(Widget child);
}

class BlocListener<B extends ChangeNotifier, S> extends StatefulWidget
    implements BlocListenerSingleChildWidget {
  const BlocListener({
    super.key,
    required this.listener,
    this.listenWhen,
    this.child,
  });

  final BlocWidgetListener<S> listener;
  final BlocCondition<S>? listenWhen;
  final Widget? child;

  @override
  State<BlocListener<B, S>> createState() => _BlocListenerState<B, S>();

  @override
  BlocListener<B, S> withChild(Widget child) {
    return BlocListener<B, S>(
      listener: listener,
      listenWhen: listenWhen,
      child: child,
    );
  }
}

class _BlocListenerState<B extends ChangeNotifier, S>
    extends State<BlocListener<B, S>> {
  B? _bloc;
  S? _previousState;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final newBloc = context.read<B>();
    if (!identical(newBloc, _bloc)) {
      if (_bloc != null) {
        _bloc!.removeListener(_onChange);
      }
      _bloc = newBloc;
      _previousState = (_bloc as StateHolder<S>).state;
      _bloc!.addListener(_onChange);
    }
  }

  void _onChange() {
    if (_bloc == null || _previousState == null) {
      return;
    }
    final currentState = (_bloc as StateHolder<S>).state;
    if (widget.listenWhen == null || widget.listenWhen!(_previousState as S, currentState)) {
      widget.listener(context, currentState);
    }
    _previousState = currentState;
  }

  @override
  void dispose() {
    _bloc?.removeListener(_onChange);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child ?? const SizedBox.shrink();
  }
}

class MultiBlocListener extends StatelessWidget {
  const MultiBlocListener({
    super.key,
    required this.listeners,
    required this.child,
  });

  final List<BlocListenerSingleChildWidget> listeners;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    Widget current = child;
    for (final listener in listeners.reversed) {
      current = listener.withChild(current);
    }
    return current;
  }
}
