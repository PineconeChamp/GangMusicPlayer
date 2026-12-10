
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QObject>
#include <QDebug>

class Backend : public QObject
{
    Q_OBJECT

public:
    using QObject::QObject;

    Q_INVOKABLE void buttonPressed()
    {
        qDebug() << "Button pressed in C++!";

        emit messageChanged("Hello from C++!");
    }

signals:
    void messageChanged(QString message);
};

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    Backend backend;

    engine.rootContext()->setContextProperty(
        "backend", &backend
    );

    engine.loadFromModule("MyApplication", "Main");

    return app.exec();
}

#include "main.moc"
