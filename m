Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676140;
	b=3fEHuMdmnG1/8rLLG01+jmOkM0vAwBmrz+YD/fVT76Fcm9mqwnwZLIBGr8vbZJFYjOiz
	 Z9aFcevNfaV+MCgkj6MjqET57lV5cFOcqRXwqtvqS63nrA0GvAmXGW+aGtc2uTNdfhfEk
	 baQlyGe/Z8S0HaBwLnzJ9SkNQvtbnjw5dPhfBRUv1sLZoFjUH1gEtY7quDM5KJ1VHoN4m
	 6ZsNCZWSz7JtYrVC0c/sHuI4UdLua8PgZa4+5l31YHEai0AeKEB2sz3QySZxfDBuCRuJk
	 9Cg0Yz4Mr05Spq6s5owwCgrWWeIsbmh8Q66BrQMGqDSSZJzuRRdtXOVPPQVn6WV7NKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yg/lECzAHr22usjgr0gH6OU8M8b0u46bUn8o8V/OVZo=;
	b=E8VbKBnziMEm7xAmwtkdcYPwZgwFKzvnyZplRm36bvHmENcEeqiobfLQmXsCDjFJMDlb
	 +Do15aVrsSAEuo7PVZb+IUT4B8ARUBj+/11IwTJBexNbEbDg08YcC++bdU2pl5DU4d7Qq
	 WdenoYDjZJVvxtmrkjWRVGfyUcBAoDe6lrGHoAI51WNCUqLVftyE69T/ANQgfWg4vkWar
	 4XG5EngaFCppsXGWOyb3k436n9UafUTRw5760kjuQt9mSGIVN2BCsqXJ1B14f6gNeU2+B
	 Q9ikXJU1RsNAPUxr3yx5fOzRyWEJQj3FGGU31JFe/8SCBXbMNmBx+qv6XdX9X7gR62A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uM1YkfoE;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42D3606A6B0
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 20:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C42D3606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uM1YkfoE
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f05bc71e01so23717975ad.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676132; x=1797280932; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yg/lECzAHr22usjgr0gH6OU8M8b0u46bUn8o8V/OVZo=;
        b=uM1YkfoEgsWchix+JK7v6xqcBufTK2/+HwmVtzd3YdUtToTru8jK4/l+5ZpohWeRsg
         SLB/wlsJkBUR94NR1e9T0MKGHZG7ZkqjBFJTMuq1G1CPuIfwadF5siCebwVwoE9gAx0V
         opyahmVGX0yFsxD/ezvV9F0R9wrlrpU6acM6spghYcK7QNtmponuHtzvEcZyfEAYMq1I
         lx/UM/xx5VL+EkrrOkbPcumrh0pvWsgiqAUb4SzUKgUOa2YBPDk8Av3A2lOrl4zblpA4
         2iiG2zBhfIJN9fzCID9eAea1zVHu+tp0cBK1G378PNn8QZseyP9fEI/6WSdUkZ8PGHUW
         cr7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676132; x=1797280932;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yg/lECzAHr22usjgr0gH6OU8M8b0u46bUn8o8V/OVZo=;
        b=ZZX7um1g1cy5R2XnxcwFekBQHjLjN2ybmO4mK2v35gby441RSEIs4YdGanr5sH/Wi1
         SHZFVf9RObeGpJ5DhokWH7OfQlytwBz4225JtOozGN4kVAfBlYbKoxLJ/z11k3T5WP45
         JXtdxolMs4aSLI1dDBaoPik9muNKBxYzjVpf6BmdZAMsxBbtk3C578OaTqP7TzeMJz59
         9f5UWQtstMzcLefx2bixW4pHuDFSrMnrBeZU81g0uWgKodEId33H/+kY9VkjTN+wl5AR
         AvPTYZgKaeC5INTSIFXTIeLw+azPgg806+yBAtHIZ/P3YmsNobILrvpaJS1FMt/dMR0e
         4vzg==
X-Forwarded-Encrypted: i=1; AL+hErHP5xY9pJc22Ps7DAi/znPYujoh7yJwpAc+hC+BlkDSqSjvYKGbk/E7APbl8oCGhtBa5+C1bc63VYbO@vger.kernel.org
X-Gm-Message-State: AB4q+uGwm160EPaPNBUek4i7ilDwPwfnf7E8OA4AspTMIl/7xYgtyevs
	z9RlD/hl2TcPLeWf50uZVihsXT4pr+cSiUK0t03DhaEq2H12erCI2bml
X-Gm-Gg: AZFdTZdaXAa1uqMIjmF71JIfGB4oHIxoq7S6gZfnWJonaZkY0JxRgnMfT6n3n2wtWJw
	v4z+0N6e1VMIiel3goX+GNBkakYOpjgwVAamk2+P4MpwYPkk7j4sKKp9CP5Zqox1qtK89hfeWfR
	+qVa8WH8XhlEmj1Qo+BH8t4zruL1iBKf4Zmk7iG4OzkfAHTOah9K9y8g52C/ej502cMXFYZqqL4
	boaYueN1V4jeCoWWOir1pF/KpkJTmO0Nnk4st18j/wWhdUTkZz06zvDK8+oFC/MZ2yl83G0IwZ3
	meudGY9XlNZoZ5oNCQkPb3rIodGKYVzbqTZU2g0H1ujyoCOH7nkka2avKjTdOlGpcQ8I07blTAn
	itlQkjTGZufNVMLOtykNr/y1X0SNp/0E5hr6MK8nx/Z5UmGok7UhPlyRmxrKOrEWsPa2lOzPv8y
	TEeYj7VGN4NNPUbBDvB2uNozJgkgyzA37MY9FZBsywmJKFIc26HUEBahGPIQuLRlsp5n0rSNDCJ
	1gdTPFOdCRmP26njV06Wja14WHJusG/YQR0KeEt7lfsWWU7yRgpDTdpR7qbgv5hFNaHaCqEIdrB
	jct4Mq8GgAYN70LTsWCD9YMQa9FBXSECi4gYtBCZq18Kc7g3Bgz6qtNYkMkfd5uY2mYAblgItnE
	TKJ5vhMRV33rA9ZxvdQ4tK8WlKUrm3j7cagosHAeulIwiQqrey6oI7zmbbSMsby24RFytvvspyv
	J0sQ==
X-Received: by 2002:a17:902:ef01:b0:2e2:dfb8:818a with SMTP id d9443c01a7336-2f1ba275078mr117415085ad.62.1796676132043;
        Mon, 07 Dec 2026 12:42:12 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:11 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	Nicolas Thibert <nithibert@gmail.com>
Subject: [PATCH v5 0/7] clk: add a driver for the ath79 PLL controller
Date: Mon,  7 Dec 2026 12:42:00 -0800
Message-ID: <20261207204207.55818-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The clocks of the Atheros/Qualcomm ath79 MIPS SoCs are set up by
arch/mips/ath79/clock.c, a CLK_OF_DECLARE driver that registers every
clock before the driver core is up. This series replaces it with a new
driver in drivers/clk.

Only the reference and CPU clocks are registered early, with
CLK_OF_DECLARE_DRIVER(), because the MIPS timer needs the CPU rate from
plat_time_init(). A platform driver bound to the same node registers the
DDR, AHB, MDIO, UART1 and PCIe clocks. Until it does, the early provider
returns -EPROBE_DEFER for them. clk-mt7621 uses the same scheme.

Patches 1 and 2 move the two remaining non-clock duties out of the arch
clock code, so that it only uses its own registers and the clk API: the
QCA956x timer interrupt workaround, and the reference clock that is
read from the bootstrap pins when the device tree has no rate. Patches 3
and 4 drop ATH79_CLK_END, which is not ABI, from the binding header, and
patch 5 adds the UART1 and PCIe PLL clock IDs. Patch 6 adds the new
driver, and patch 7 removes the old code.

Tested on a TP-Link Archer C7 v2 (QCA9558) with an LLVM build. The CPU,
DDR, AHB and reference rates (960, 800, 266.67 and 40 MHz) match those
of the old code. The serial console, both GMACs, the PCIe PLL with a
QCA9880 behind it, and the WMAC all work, and no devices are left
deferred. The debugfs clk_summary, consumers included, is the same as
with v2, and stays the same when the clock-frequency of the reference
clock node is removed. These results are from v3; v4 only changes the
QCA956x rate calculation and v5 the QCA953x one, which the C7 doesn't
use. The other SoCs are
not tested on hardware. For each SoC the rate calculation was compiled
in userspace together with the old code and fed 2 million random
register sets. The results are identical, except where the old code
overflowed 32 bits with register values that no real setup uses, and on
QCA956x, where v4 fixes the upper fractional part of the PLLs.

The series is based on next-20261207, which has commit ee9a78f4e103
("MIPS: ath79: qca953x: use the mean CPU PLL fraction when dithering")
from the MIPS tree. That fix is to arch/mips/ath79/clock.c, which patch
7 removes, so patch 6 carries it over to the new driver.

Changes in v5:
- Rebase on next-20261207.
- Use the mean of the dithered QCA953x CPU PLL fraction in the new
  driver, as commit ee9a78f4e103 now does in the arch code. Not tested
  on QCA953x hardware.

v4: https://lore.kernel.org/all/20261114234222.88337-1-rosenp@gmail.com/

Changes in v4:
- Fix the upper fractional part of the QCA956x PLLs, which the old
  code computed as (hfrac >> 13), always 0, and follow the formula in
  the QCA9563 datasheet. NFRAC[17:5] is not zero at reset, so rates now
  differ from the old code on QCA956x (review feedback). This part tested on
  Archer C7 v4.

v3: https://lore.kernel.org/linux-clk/20261111215729.10683-1-rosenp@gmail.com/

Changes in v3:
- Register the reference clock read from the bootstrap pins as the
  provider of the reference clock node instead of with clkdev, so that
  its other consumers, such as the AR933x UART, find it and fw_devlink
  doesn't hold the platform driver back when the device tree has no
  rate. Drop the clk_get_sys() fallbacks (review feedback).
- Wait for the PCIe PLL update to finish after each write in unprepare
  too (review feedback).
- Add the UART1 and PCIe PLL clock IDs in one patch (review feedback).
- Drop ATH79_CLK_END from the binding header instead of growing it, as
  the number of clocks is not ABI, after moving the old clock code off
  it (review feedback).

v2: https://lore.kernel.org/linux-clk/20261110013646.1582970-1-rosenp@gmail.com/

Changes in v2:
- Post the new driver as one patch, instead of moving
  arch/mips/ath79/clock.c to drivers/clk and cleaning it up over six
  patches (review feedback).
- Register only the reference and CPU clocks with CLK_OF_DECLARE, and
  the others from a platform driver (review feedback).
- Describe the SoCs with match data, and read the CPU, DDR and AHB
  selection of AR934x and later with one function.
- Keep mapping the AR934x SRIF block from its fixed address. It lies
  inside the wireless MAC registers, which ath9k claims, so it can't be
  a reg entry of the PLL node.
- Drop the clkdev registrations, which have no users.

Claude Code (Claude Opus 5.5) was used while preparing this series. It
wrote most of the new driver from the old one, together with the
userspace test of the rate calculation. I reviewed and tested every
change and take responsibility for it.

Rosen Penev (7):
  MIPS: ath79: apply the QCA956x timer workaround in setup
  MIPS: ath79: move the bootstrap reference clock to setup
  MIPS: ath79: stop using ATH79_CLK_END
  dt-bindings: clock: ath79: drop ATH79_CLK_END
  dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
  clk: add a driver for the Atheros/Qualcomm ath79 PLL controller
  MIPS: ath79: remove the old clock code

 MAINTAINERS                           |   8 +
 arch/mips/ath79/Makefile              |   2 +-
 arch/mips/ath79/clock.c               | 688 ----------------------
 arch/mips/ath79/setup.c               | 107 ++++
 drivers/clk/Kconfig                   |  12 +
 drivers/clk/Makefile                  |   1 +
 drivers/clk/clk-ath79.c               | 805 ++++++++++++++++++++++++++
 include/dt-bindings/clock/ath79-clk.h |   4 +-
 8 files changed, 936 insertions(+), 691 deletions(-)
 delete mode 100644 arch/mips/ath79/clock.c
 create mode 100644 drivers/clk/clk-ath79.c


base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
-- 
2.56.1

