package com.team.domain;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.util.Calendar;
import java.util.GregorianCalendar;

import static org.assertj.core.api.Assertions.assertThat;

class UserTest {

    private User userUnderTest;

    @BeforeEach
    void setUp() {
        userUnderTest = new User();
        userUnderTest.setExpiration(new GregorianCalendar(2020, Calendar.JANUARY, 1).getTime());
    }

    @Test
    void testGetExpiration() {
        assertThat(userUnderTest.getExpiration()).isEqualTo("result");
    }
}
