#include <flutter/dart_project.h>
#include <flutter/flutter_view_controller.h>
#include <windows.h>

#include "utils.h"

int APIENTRY wWinMain(_In_ HINSTANCE instance, _In_opt_ HINSTANCE prev,
                      _In_ wchar_t* command_line, _In_ int show_command) {
  // Attach the console for debug output
  if (AllocConsole()) {
    freopen("CONOUT$", "w", stdout);
    freopen("CONOUT$", "w", stderr);
  }

  // Initialize COM
  ::CoInitializeEx(nullptr, COINIT_MULTITHREADED);

  flutter::DartProject project(L"data");

  std::vector<std::string> command_line_arguments =
      GetCommandLineArguments();

  project.set_dart_entrypoint_arguments(std::move(command_line_arguments));

  flutter::FlutterViewController::ViewProperties view_properties;
  view_properties.title = L"SmartMenu Kiosk";

  // Create the Flutter view controller
  auto flutter_controller = std::make_unique<flutter::FlutterViewController>(
      1024, 768, project);

  // The window frame and show mode values are ignored, as the window
  // has already been created and had its frame set by the browser. See
  // the documentation on the CreateWindow call below.
  flutter_controller->ForceRedraw();

  return RunEventLoop();
}
