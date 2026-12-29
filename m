Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527655;
	b=0ynWXMeXJPx5TI2mqvN3T6knVrTPcxk5+MQ6xoxOh7TVoHZKWatPj+9NNkLrQNBOZGcX
	 q0Jwn5B8yQGz1p0sWynrq36XxYqoRG7K+RhrrFYBpDCaEz+6E+Buy64NDHamJw4d+hreV
	 690hZ6/rAC5di0Ycu+ExUOdDIkaOYKll+UD/2T0tatEh0GyyJ+hNhjiMfn8Y2SdU70gZ7
	 WLioxXcBGPK3YVrB3tI1vkdM4nkixoybq4uOa8ZPWjp+Jw+SDGHAmRlyRPw/iFwx+m+2E
	 GuL/zS1znI4baBJT807gG4CZdbBWK7JHyMJw4Orkn5OsOOoWY7e/DWcUVNSeux7rIdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G/d9RSyk2IPiz6PlCrW16ZMr3cbaaPnSpg8XtJ0AhV0=;
	b=ns7cZQEcsXPCW4wsS+wLHsIT5UsDE6p2+stsSYMmU1iG4WaPB1jcSh7t+o1UbHbVcgn1
	 kwAwsrAItuBy4UZSKAmwVBN7+2qLsXFwRfDulDLN4/D7kQk9QnXT2Jik7RrSq+890b1WF
	 m5sf/q4kUh3KFfJOyeqmkE8fYZjNuvVDYAuOyu/l6gDPf8jxq/y6tro7p5LbK/rq1AG8Y
	 QOSXKt42jkWHgt0QGw8BXChkRUvziHKSU+/qivbPMSoGRcTZJe1ktgwgFWyEz74PGqSXv
	 ToPOAt+jUk/eZBdNGDvYzuvKk7A/bCmY+kWmCD+F30ZO+blIIsW+DyiUDd/rso2U4uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynmSPgPW;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06170606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06170606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynmSPgPW
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b546061d58so7411546c88.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 23:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798527654; x=1799132454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G/d9RSyk2IPiz6PlCrW16ZMr3cbaaPnSpg8XtJ0AhV0=;
        b=ynmSPgPWzoXibFhr0pS0vQMActzQWKMn3keu3BWjlap+OjF5+addJpdNeThntyGwkF
         DQDg7aIjE/r3s+bYzjbxDwpyJmJ3W6vIRdmokqg75nBptOfUtPjMeoBcrWiiCH1eAeEi
         0DAY0Ri8NJOyDP/V7pooBOvwFfrfGHZY0v+q4ppiSPBoKAu9C1y4mj9qQfynrtHx9Oa1
         XYXIVCIOwSdxYoL+d6SshDETSumQPBe5EnFMV06eJSBmEoGZeWC2ngty41M5zkVNQOoc
         izlduAToD02XIaMNgno3CwXug6fnw9tqkMZXTfrmVsM5QI4vtlDZVRrkt4+Gr+SIa5iz
         8EFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527654; x=1799132454;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G/d9RSyk2IPiz6PlCrW16ZMr3cbaaPnSpg8XtJ0AhV0=;
        b=VvysyiTJqAlKJgG0HMTxuWd0sR6iG2lWo3yXuOEe945oT0fahRWl0WyNxhWUBhlOJS
         SWgbYHcm1OwhiojDubT5ytSgTtFDUE06nO0Vv08DfMyPwmEHRfYfNIt/5xjZx+/7gIuZ
         MGosXj6wpNlFKGrREpywhgrg4b711X4Te58qi2UA+1snOuTG8Cpq14FTyxK5/E2a+v6o
         EaQ0XOf4wdppujnhmKtvPINfCUbMdrrsPEadni/YdSnXgJDVbKbZRiNnICH7E18iZ8J/
         WIH9mk771yEbt9SWpKLBsDklkv7NkRFofG1WQ+OwkH7e9pAbCIHtcVtrII/PLxS0bINW
         lfAA==
X-Forwarded-Encrypted: i=1; AL+hErEOv6a5DKhPRddfJvpN1ef3xkzqEMlGgo2TwReWHG/aHNf1K5oWf6Re7nCROuiBbO2xv/QmcMM/R9xp@vger.kernel.org
X-Gm-Message-State: AB4q+uFm3BIPLuXO5zq0MSFFJTDZr0q27wlkypUl1b06h/3fAsacuDff
	aCsugTUFf7tB1pwCdeDPFWOHYaf8yxqQsmD+cWPBmFPLSyqAckXMhpwG9/BODrijlZNTMGzg
X-Gm-Gg: AZFdTZeD5M89WoSB25BNB3bIwNTZGlPHbgHNVkazQ2IuSKdOCFtQRIF85FM75y7y37H
	ehmCo3wVQmnwucKQefJG23GFR2IVXTZ5s5ApO+IRIOR1LuicvMmkvLZOyCXB5s0CHQ13dJHq4p2
	Ih2psMrKvkf4ujHoeyKs97cQGAvLwSw9QB3KGfPQZDo6IgDTSadkc6zmU7gfYtgyd2teED2RS7J
	fwLnxZ7wQ8WTTAPNkZZe7ospXFMxxWJQY2+CTn/J4dwYnRwuERGMaEtRCPTdMaQvvwrSCYju0Yg
	o1IfxTd7yqHWvmvVwkoRAWBNPZpYSm22/MUJ2G3LKmIcekeQKxcokUdU6dl82Ptzta6bkcfB1OR
	uwATjrNfMyXgx6qC99/OKwm3iBEaFrXvYUGYsn2v2BncSpAviCIB2vj2BvXB8uW8E60dOHChWO8
	Pu0K/vHGdsE57blkydQuHB3u7Gw7DMPjv4VhMIzeDvcgj3vAnHfFe1X+f7OqshzAZcvHH47fkEl
	bjndHvrUo2hMt0bDivFSBEZWTWIglNUhTaIjVi1iX6i8GO2Uw+SMKXEhw9/e2m+Awojp8DuhywK
	4JF8x5OzvzFC1x/nnLYMBg9ffhPVfMwKrmIRoc1n5KkO0e2nQj3pSI383uMJYmUVNVV9
X-Received: by 2002:a05:7023:c9c8:20b0:1c6:3104:b9df with SMTP id a92af1059eb24-1c9b94db263mr22009562c88.27.1798527653847;
        Mon, 28 Dec 2026 23:00:53 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm95240158c88.10.2026.12.28.23.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:00:53 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kever Yang <kever.yang@rock-chips.com>
Subject: [PATCH v8 0/3] Fix poweroff restarting the board on Firefly-RK3399
Date: Tue, 29 Dec 2026 15:00:22 +0800
Message-ID: <20261229070025.647-1-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Firefly-RK3399, power-off can bring the board straight back up.
Release the board's power-hold lines in a sleepable power-off
prepare handler before the final RK808 shutdown write.

Changes since v7
----------------

Sashiko pointed out that v7 could leave GPIO1_B5 asserted when
pwm-backlight never binds. The Firefly-RK3399 rev. 1.0 schematic [1]
labels B5 as PWR_HOLD, A1 as BL_EN and D0 as CPU_DET. B5 feeds the
power-enable circuit. D0 goes to the board MCU.

Patch 3 moves the backlight enable to A1. The PMIC owns D0 and B5
and releases them in that order, followed by one 200 ms delay.
This follows the BSP sequence. The minimum delay has not been
measured. Patch 2 is unchanged from v7.

Patch 1 now limits power-hold-delay-ms to a single value for the
whole sequence. The driver reads only one value. The v7 schema
also accepted arrays such as <200 50>.

Testing
-------

On the board I used a 7.4-rc3 kernel with the same RK8xx changes and
the installed Armbian DTB with only two properties changed. I moved
backlight enable to A1 and added B5 after D0 in power-hold-gpios.

I booted twice with DC connected and USB Type-C unplugged. With
pwm_backlight_driver_init blacklisted, pwm-backlight did not register.
In the other run it bound and owned A1, which read low. No panel was
attached. In both runs RK808 was bound and D0 and B5 were high outputs
owned by power-hold at 2, 10 and 20 seconds after init started.

Both runs logged the power-off request at 20 seconds. The work LED
stayed off and no spontaneous restart was observed before manually
cycling DC. The LED driver can turn the LED off before the PMIC
callbacks. I did not measure the rails or capture the final shutdown
over UART.

A separate run with the candidate DTB produced no usable samples.
The installed tree differs in its CPU regulator settings [2] and
SD supplies. I have not isolated the cause.

On arm64 QEMU virt, I tested the RK8xx and pwm-backlight drivers
with simulated GPIO, PWM and I2C providers. I used the GPIO and
delay properties from the compiled Firefly DTBs, with B5 initially
high. With pwm-backlight disabled or its probe deferred, v7 left B5
high at the simulated RK808 shutdown write.

With v8, D0 went low before B5 with the backlight driver disabled,
deferred or bound. Both GPIO writes ran with IRQs enabled. In nine
runs the interval from the B5 write to a lower priority prepare
handler was 203-216 ms in guest time. The final transfer used the
I2C adapter's atomic path with IRQs disabled.

On ec4bfec84a86 I built an arm64 Image with CONFIG_DEBUG_ATOMIC_SLEEP
enabled and the Firefly DTB. I also compiled the RK8xx core, I2C,
SPI and PWM backlight objects with W=1. The binding examples and
targeted checks on the Firefly DTB passed. For all seven bindings,
the new constraint rejects two delay values and accepts a single
value. A full check of the Firefly DTB reported the same USB2 PHY
diagnostics as the unmodified tree.

Claude Code and OpenAI Codex assisted with the schematic review,
patches, commit messages and test tooling.

[1] https://github.com/armbian/armbian.github.io/blob/main/board-schematics/firefly-rk3399.pdf
[2] https://lore.kernel.org/all/20261211-rk3399-firefly-vdd-cpu-b-v1-1-1e2a3b277fa3@baylibre.com/
v7 discussion at https://lore.kernel.org/all/20261217041427.926-1-yaozhonguwl@gmail.com/

base-commit: 65e4fd942f72a9dba0e4e257290c4fa1aa756854
