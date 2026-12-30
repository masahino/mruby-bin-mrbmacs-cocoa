#define MRBMACS_COCOA_KEY_TEST
#include "../tools/mrbmacs-cocoa/event-cocoa.c"

#include <assert.h>

static void
check_key(NSString *characters, NSEventModifierFlags modifiers,
          NSString *expected_key, NSString *expected_input)
{
  NSEvent *event = [NSEvent keyEventWithType:NSEventTypeKeyDown
                                  location:NSZeroPoint
                             modifierFlags:modifiers
                                 timestamp:0
                              windowNumber:0
                                   context:nil
                                characters:characters
               charactersIgnoringModifiers:characters
                                 isARepeat:NO
                                   keyCode:0];
  NSString *input;
  NSString *key = mrbmacs_key_name(event, &input);

  assert([key isEqualToString:expected_key]);
  assert((input == nil && expected_input == nil) ||
         [input isEqualToString:expected_input]);
}

int
main(void)
{
  @autoreleasepool {
    check_key(@"A", NSEventModifierFlagShift, @"a", @"A");
    check_key(@"!", NSEventModifierFlagShift, @"!", @"!");
    check_key(@"F", NSEventModifierFlagControl | NSEventModifierFlagShift,
              @"C-f", nil);
    check_key(@"f", NSEventModifierFlagOption, @"M-f", nil);
    check_key(@"\r", 0, @"Enter", nil);
  }
  return 0;
}
