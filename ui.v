import ui

struct App {
mut:
    window &ui.Window = unsafe { nil }
    label  &ui.Label  = unsafe { nil }
}

const (
    win_width  = 600
    win_height = 600
)

fn main() {
    mut app := &App{}

    app.label = ui.label(
        text: 'UI Vlang'
    )

    app.window = ui.window(
        width: win_width
        height: win_height
        title: 'test window'
        children: [
            ui.column(
                children: [
                    app.label
                    ui.row(
                        spacing: 10
                        margin: ui.Margin{250, 100, 100, 250}
                        children: [
                            ui.label(text: 'hello')
                            ui.label(text: 'hello')
                            ui.label(text: 'hello')
                        ]
                    )
                ]
            )
        ]
    )

    ui.run(app.window)
}
