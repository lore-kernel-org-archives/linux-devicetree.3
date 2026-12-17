Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480883;
	b=rK1EmU1Nbv6PuASdOSDUFKO203ILY7Vz+g98Wccmmg3H8KXfoORTPF6WGLfRmMOBP3/+
	 3HfG0lPK6us4Be7qkJS9q0StvYHL/GaHZe5BUvs8/EEvCEIFnORjpv+XkUqC2ouPOquKp
	 00tYqPLF1fFwdE1vS98lZyeOCq5ZBmJMo7/ffu4NwL7vT+CLTfF2DiLbVVoGE5JQicU0R
	 xOuvL9mCaw5N7FfIu10PQY+a7qIxEHmbIJAJQ75eY/j78j1NJ3mzqnyU62xRBBwp6AC3+
	 I69Oou5vJ3b0JFDiqUXHlljmo/Ejn8BsbHcVvDYWk7kLDO2iYMlq731Ovz8rKklfvYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fxk4QCpJrUGZG4S9hTe9LB3jYSTTHAEkGlPJyb5VVqE=;
	b=h5DHMEk2E8BDuxJDcIOOf7xgkT0Wi1j2+Yk54EQ+8Kgwd+FtOfBqvDxljOr4EgXRDOw6
	 MAkXkBKR0ow8eP7XtYTe5UKsmAkBxVYu6/q2sRB1Y/44jzLLtxbeEO8P+2VVQVO+h+yc5
	 4eZn3ReN22wDhYpvOVo3F2reUB3wkvIFEunrnuCyA6kqTaQFMwOghPDDzK7iGAEfsMgJl
	 AGi2Eub1W49xmkOuBVnc74912r6JQExyD2i07c5DYelYkbzZKP3+3yOCxAJ6VerzoinBC
	 ZraTj1hC4LcJO+ZNCNl5lpIwVJ0MPuwkHB8CuCFMbhZN6ACXe10Phlq/4LGOsPQ0jJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3dvX8VB;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAEC606A320
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BAEC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3dvX8VB
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso803826eec.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 20:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480882; x=1798085682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fxk4QCpJrUGZG4S9hTe9LB3jYSTTHAEkGlPJyb5VVqE=;
        b=Q3dvX8VBVu2ywPBUt1e0xewVay7BjuFZLXscpJGlKp1YmIsP1koQAka+f6xiMlKyiu
         siNjLlee1K1z7rWA+zr/ExQUG7PnrYf92ZIP7uJ7ERLUnglfPiJZbJ04OjKu/BtcrfZr
         t3P2IP0F8VP4Xt+vz2GcXpQa3h5pOP+Vu4IDXlzgD9JU10S2QMA151N4VBiMTcmNJUyN
         dJp8FGmlEGmDX/jkcOld097K19wOQRIwFSCv30feRo01Z/dH1rSr4cwgaBW9HiQy0zLF
         JxxqWPDcEObngUFSgcWTrxDTadAsAngsW98VefXoNrUNnRsTu7E0KJsiyD/sXJL7xCHn
         y/aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480882; x=1798085682;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fxk4QCpJrUGZG4S9hTe9LB3jYSTTHAEkGlPJyb5VVqE=;
        b=FmZHjwW1EiqdghVmIikGlAc8A9ou+4ElG9/9tD4LmEl1djHx5aPo5eDAFVcWKWUyEO
         wCRa7BhqZ/mZsU/RB+yHShxYxWoLn/DHuBALFFnTbGMfaENWYqqcMJVGVjOUd1rH6Ftn
         5L3Z4u29Ee4Qu1DvRcT0hG52gTGeLI1BSIySakv9FEpM2P4JIDc9j1t7X7Aq4Pakc5b0
         SqPbqUMh9z9la5hUg+mDX0Wo9IUSBs/Gbi5mlGypYcWICrLTkyzfTnmUe/73OPCTjX0a
         3RyvDa/H1DnEzlTrNl77R82DcfSJDdG0+74HR4o57fXBNvPpNrMCi5/jWser3e5QCH1U
         BfSg==
X-Forwarded-Encrypted: i=1; AL+hErGhqfETfuuomvzOzm2tbHuukppKopZzSeqoE93bPggRejHEbINnNbLqEXCVtoh37UduF4wXvMk4LRDP@vger.kernel.org
X-Gm-Message-State: AB4q+uFBKRIlaryYDF/V8z27ZwsmyakuU2/qmmmSvsGUitd5oiz9WQIs
	E/QzAysMOMBWXmeCtXzNCKDE7IiC7cbxwoLWDyIzSPrXMKBgbdddmBUa
X-Gm-Gg: AZFdTZelSIBzesY0P/P4Sz6NCDgfzFUbfP7XPLOHyBhRlImq2P0mT7qhRVOmEFIVt0G
	EuuB+3E6pblc+2s9QIrZiUT/kOpx3DIJtKgAr1j+9VGNjC3jn3yljjdUmaGZWW/dptl+XcSiVQL
	qiGTaZ5z4sQRq4UKRvE2c5Y7VLWffVdQeIVcmQ/PM+nhOfTlhW0gleMdDRBPKIFGWO3Hapoa5gi
	e3TWzcAozyTMzp9iK8Br7o/k7L+qSsHzdEDWlIOucbQ4JI1ZII3f42TprSu8OqODXys6z6woOh5
	vQDPZoI8oXj2A5JAB5cWb4lDEhm3C9J168+el385EJtD9TbhuLx6fnsHsbGA88nHlL/A2J43+Pg
	3Y7ABRns0HmEhMfKRfmgY9xP+R7ggKxiP0lYClrWmiS8Yv076ynfFkc/wMoxME4p6OAg9mUo4dz
	52/LDTxfROCl87uxekSPCj9c/5RxFPw4G+XNSniVv8VPQI3fc6/JSSei/0ZUVuN7l1MeRz1xFtW
	IBX3Tnn+HlXUZ9IzDVRRd5ceza+RGzTCpoHouNmDHs6mX3StncRVsLd8HlLnEg8jZ9b47Q3YQgN
	kE/rL3EYhLaUpV+inspTGSJeQTtFvaIj3ObBZE6+SMzZRShUEC8+/P4XOcvn9vwp8BdlaTPEsDP
	7EZyiPppxlXCd/Q==
X-Received: by 2002:a05:7300:2146:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38a7258570emr706282eec.5.1797480881734;
        Wed, 16 Dec 2026 20:14:41 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm18143399eec.27.2026.12.16.20.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:14:41 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/3] Fix poweroff restarting the board on Firefly-RK3399
Date: Thu, 17 Dec 2026 12:14:23 +0800
Message-ID: <20261217041427.926-1-yaozhonguwl@gmail.com>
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

On Firefly-RK3399, poweroff can bring the board straight back up.
U-Boot reports a power-on reset. The vendor kernel drives GPIO1_D0
high during normal operation and drops it before requesting shutdown
from the RK808. This series describes that line and the vendor's
200 ms settling time in the device tree.

GPIO1_D0 must stay asserted while the board runs. Releasing it
prepares the board for the RK808 shutdown write. The PMIC still
performs the power-off. A gpio-poweroff handler would pulse the
line and expect that sequence itself to turn the board off.
Keeping the GPIOs with the system power controller lets the driver
acquire them at probe and release them in order before the write.
The 200 ms delay follows the BSP. I have not measured the minimum.

The vendor also releases GPIO1_B5. Mainline assigns that line to
pwm-backlight, which deasserts it in device_shutdown() when bound.
This series leaves that assignment alone.

Changes since v6
----------------

* As Heiko pointed out, the final power-off callback runs with
  interrupts disabled. Move the GPIO operations and settling delay
  to SYS_OFF_MODE_POWER_OFF_PREPARE. Keep the PMIC register write
  in SYS_OFF_MODE_POWER_OFF.
* Shorten the comment in the probe path shared by I2C and SPI.
  Declare the loop counter outside the loop. Register the prepare
  handler only when the power controller has power-hold GPIOs.
* Carry Rob's Reviewed-by forward. The binding and board diffs
  are unchanged.

Testing
-------

I built the arm64 Image and Firefly DTB and compiled the RK8xx core,
I2C and SPI objects with W=1. I booted 7.4.0-rc3-firefly-v7-adb with
CONFIG_DEBUG_ATOMIC_SLEEP=y on a Firefly-RK3399 with an RK808.
I used a minimal initramfs and the installed Armbian DTB, which
already describes the GPIO and delay from patch 3.

With DC power connected and USB Type-C disconnected, the test
recorded the RK8xx driver bound and GPIO1_D0 held high by the
power-hold consumer immediately before requesting power-off.
The activity LED went out and stayed off. The board did not reappear
on the network during a two-minute observation window. This was one
power-off trial. The log ended before the power-off syscall, so I
could not check for atomic-sleep warnings during the final callbacks.

The v6 cover letter describes the earlier comparison with and without
the GPIO on a downstream kernel. The previous versions and review
history are linked there.

https://lore.kernel.org/all/20261101154053.3874-1-yaozhonguwl@gmail.com/

Claude Code and OpenAI Codex assisted with the original analysis,
patches and commit messages. For v7, Codex helped address the review
comments, build the kernel, prepare the test harness and summarize
the board results.

Yaozhong Li (3):
  dt-bindings: mfd: rk8xx: add board level power hold GPIOs
  mfd: rk8xx: Release power hold GPIOs in power-off prepare
  arm64: dts: rockchip: fix power-off on Firefly-RK3399

 .../bindings/mfd/rockchip,rk801.yaml          |  5 +-
 .../bindings/mfd/rockchip,rk805.yaml          |  3 +-
 .../bindings/mfd/rockchip,rk806.yaml          |  1 +
 .../bindings/mfd/rockchip,rk808.yaml          |  5 +-
 .../bindings/mfd/rockchip,rk816.yaml          |  5 +-
 .../bindings/mfd/rockchip,rk817.yaml          |  4 ++
 .../bindings/mfd/rockchip,rk818.yaml          |  5 +-
 .../mfd/rockchip,rk8xx-power-hold.yaml        | 42 +++++++++++++++++
 .../boot/dts/rockchip/rk3399-firefly.dts      |  2 +
 drivers/mfd/rk8xx-core.c                      | 46 ++++++++++++++++++-
 include/linux/mfd/rk808.h                     |  4 ++
 11 files changed, 115 insertions(+), 7 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml


base-commit: 65e4fd942f72a9dba0e4e257290c4fa1aa756854
