Bloc Storage
================================================================================

A lightweight package for storing and retrieving BLoC instances globally

1. Easy storage of BLoC instances
2. Easy retrieval of BLoC instances
3. Clear specific or all stored BLoC instances


Basics
================================================================================

Syntax
----------------------------------------

To initiate a store , call the `BlocStorage.store` method, and pass the required
bloc:

``` dart
    BlocStorage.store<AuthBloc>(
      context.read<AuthBloc>()
    );
```


To retrieve a stored bloc, call the `BlocStorage.retrieve` method, and specify the required bloc

``` dart
    BlocStorage.retrieve<AuthBloc>();
```


To clear a stored bloc, call the `BlocStorage.clear` method, and specify the required bloc

``` dart
    BlocStorage.clear<AuthBloc>();
```

 
To clear all stored bloc, call the `BlocStorage.clearAll` method, and specify the required bloc

``` dart
    BlocStorage.clearAll();
```
Installation
================================================================================

Grab it from [pub.dev](https://pub.dev/packages/bloc_storage/install).


