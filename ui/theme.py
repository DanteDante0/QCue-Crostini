"""Zero-glare theatrical booth theme palette and QSS stylesheet."""

import sys

_FONT_STACK = (
    '"Helvetica Neue", ".AppleSystemUIFont"'
    if sys.platform == "darwin"
    else '"DejaVu Sans", "Liberation Sans"'
)
_FONT_SIZE = "12px" if sys.platform == "darwin" else "11px"
_BTN_PAD = "5px 10px" if sys.platform == "darwin" else "4px 8px"
_TAB_PAD = "6px 12px" if sys.platform == "darwin" else "4px 9px"

BOOTH_PALETTE = {
    "bg_base": "#000000",
    "surface": "#0D110E",
    "surface_alt": "#131915",
    "border": "#1F2A22",
    "active_highlight": "#1E5631",
    "accent": "#50C878",
    "panic_red": "#FF3B30",
    "warning_amber": "#E5A00D",
    "text_primary": "#E6ECE8",
    "text_muted": "#7D8C82",
}

BOOTH_QSS = (
    """
QMainWindow, QDialog, QWidget {
    background-color: #000000;
    color: #E6ECE8;
    font-family: __FONT_STACK__;
    font-size: __FONT_SIZE__;
}

QToolBar, QFrame#TopToolbar, QFrame#InspectorPanel, QFrame#ActiveSidebar {
    background-color: #0D110E;
    border: 1px solid #1F2A22;
}

QPushButton {
    background-color: #131915;
    color: #E6ECE8;
    border: 1px solid #1F2A22;
    border-radius: 4px;
    padding: __BTN_PAD__;
    font-weight: 600;
}
QPushButton:hover {
    border-color: #50C878;
    background-color: #17241B;
}
QPushButton:checked {
    background-color: #1E5631;
    border-color: #50C878;
    color: #E6ECE8;
}
QPushButton:disabled {
    color: #4D5951;
    border-color: #141B16;
}

QPushButton#GoButton {
    background-color: #1E5631;
    border: 2px solid #50C878;
    color: #E6ECE8;
    font-size: 14px;
    font-weight: 700;
    padding: 6px 20px;
}
QPushButton#GoButton:hover {
    background-color: #266E3E;
}

QPushButton#PanicButton {
    background-color: #5C1410;
    border: 2px solid #FF3B30;
    color: #E6ECE8;
    font-size: 13px;
    font-weight: 700;
    padding: 6px 14px;
}
QPushButton#PanicButton:hover {
    background-color: #8B2019;
}

QLineEdit, QSpinBox, QDoubleSpinBox, QComboBox, QTextEdit, QPlainTextEdit {
    background-color: #090C0A;
    color: #E6ECE8;
    border: 1px solid #1F2A22;
    border-radius: 3px;
    padding: 3px 6px;
    selection-background-color: #1E5631;
}
QLineEdit:focus, QSpinBox:focus, QDoubleSpinBox:focus, QComboBox:focus {
    border-color: #50C878;
}

QTableView {
    background-color: #000000;
    alternate-background-color: #070A08;
    color: #E6ECE8;
    gridline-color: #1F2A22;
    border: 1px solid #1F2A22;
    selection-background-color: #1A365D;
    selection-color: #E6ECE8;
}
QHeaderView::section {
    background-color: #0D110E;
    color: #9BB0A2;
    border: 1px solid #1F2A22;
    padding: 4px 6px;
    font-weight: 600;
}

QTabWidget::tab-bar {
    alignment: left;
}
QTabWidget::pane {
    border: 1px solid #1F2A22;
    background-color: #0D110E;
}
QTabBar::tab {
    background-color: #070A08;
    color: #7D8C82;
    border: 1px solid #1F2A22;
    padding: __TAB_PAD__;
    margin-right: 2px;
}
QTabBar::tab:selected {
    background-color: #0D110E;
    color: #50C878;
    border-bottom: 2px solid #50C878;
}

QSlider::groove:horizontal {
    height: 6px;
    background: #131915;
    border: 1px solid #1F2A22;
    border-radius: 3px;
}
QSlider::handle:horizontal {
    background: #50C878;
    width: 12px;
    margin: -4px 0;
    border-radius: 6px;
}

QStatusBar {
    background-color: #0D110E;
    color: #9BB0A2;
    border-top: 1px solid #1F2A22;
}
""".replace("__FONT_STACK__", _FONT_STACK)
    .replace("__FONT_SIZE__", _FONT_SIZE)
    .replace("__BTN_PAD__", _BTN_PAD)
    .replace("__TAB_PAD__", _TAB_PAD)
)
