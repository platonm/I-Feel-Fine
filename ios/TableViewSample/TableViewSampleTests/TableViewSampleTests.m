//
//  TableViewSampleTests.m
//  TableViewSampleTests
//
//  Created by fujita taisuke on 2012/11/19.
//  Copyright (c) 2012年 Revolution 9. All rights reserved.
//

#import "TableViewSampleTests.h"
#import "ViewController.h"

@implementation TableViewSampleTests {
    ViewController *viewController;
}

- (void)setUp
{
    [super setUp];
    viewController = [[ViewController alloc] init];
    [viewController view]; // Force viewDidLoad
}

- (void)tearDown
{
    viewController = nil;
    [super tearDown];
}

- (void)testNumberOfSections
{
    NSInteger sections = [viewController numberOfSectionsInTableView:viewController.tableView];
    STAssertEquals(sections, (NSInteger)2, @"グループ数は2であること");
}

- (void)testNumberOfRowsInSection0
{
    NSInteger rows = [viewController tableView:viewController.tableView numberOfRowsInSection:0];
    STAssertEquals(rows, (NSInteger)4, @"ビートルズのメンバーは4人であること");
}

- (void)testNumberOfRowsInSection1
{
    NSInteger rows = [viewController tableView:viewController.tableView numberOfRowsInSection:1];
    STAssertEquals(rows, (NSInteger)4, @"レッド・ツェッペリンのメンバーは4人であること");
}

@end
