Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798129181;
	b=EXBOPN6HIwEqP+Ba2WziF2U5kVoljFzCjwB90FA/tb6k+oANrfaTLm7XU5Smi5BfpE92
	 RvtzwNUA0FK19bF2sNLGuKQiawnEI7TJRsjcFHCjpN9vnphoBt3hvoRtdjuQRhyMgtv1y
	 gLQ5txadoWSh0O96pOfzDtETh34D2ulBjd7sad8GvIZLAF05+678GBHjSwhzvYuRuGGWE
	 BxKCXUQqfma6iFVQQ0UG+4aUY6JIsko7pL6V68MO6nHMaAjt9TbaAmnG0Jk6wUM9lyJNl
	 7HgmIbWgSkTGMhm/ZEifS9VTTbPBVN5jLUTg515swxrUnDyxz32JRUiv6MFUl220jLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129181;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=zxA1rhnM3Re6azv4ApcKrGiK7WyD3DBLOV9b4N29IJs=;
	b=OMjlb7a5N3QDPNUT1rXrIllOeeiiN1wmTKEx6palokxbs7rDyYF6PYXn2zwg0OCvARRw
	 2BTagYUIpdzjvZUTzq2zUMZsbD1lGRlyNLrq4fpRBWXMYs30onU2Y8O+D6Bv/TTPqkenM
	 WqpLhg0Y8i68QXSBHzxHItCgHw4iGCpEzV+Bbk85/idQFb3TgJjb/gDaWizp0CW9DkwJu
	 OD1Kj2edilFriy4d/WDg1yzyy1RRn4fUHpEvEhNS1BTkIb4F2VlqM+bbdV2IUedI9cMBu
	 h+9cCavhKRFnyw1HnjLUn/5nGDNyXljaMWNJMJSbz5b94YIc3DDsQf+EAo9tmi73Z4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnLpxisc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BF8606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 16:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnLpxisc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798129181;
	b=s2pVpwmWPiHX2763H7/rVqvJAIS7zLNJ8BA4N12hiSJk0gkpfCYrB7E+LL52yabhlk1H
	 VABzxub4AdnP6neTPoRQFdzXUsMWHTS+17AcrOWJ17fGHnGIubz1PBLKSzURDFGWz28xJ
	 izUHU7VfJLjfPk17Id3WWiTqBCrjOi+VjI69UFXnKmR5peejrag185R2u+5pDTjryhh3Z
	 xkn8ilaXL5xSFwitpfhGJTmjaY7VphV3+uE2Y1yEHN1DZHWYyGkpl0/cq5Q73AC+2Vpgb
	 qieqswQvWO3ntKXiih/N0i7erOTP9zqFIWc94zgZfy4aM5QLMVjP9jTM3MFxIrms4lQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798129181;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=zxA1rhnM3Re6azv4ApcKrGiK7WyD3DBLOV9b4N29IJs=;
	b=KN9PmNUNCqqaEsmeI2Kxiy72lJG3az5u5HhjXK/tMmE2m+lBBNqL8YDSuyKt8DmK9OOg
	 zYbL2D0RVjX/Ja5CNUPe1eX5y0GwiSX0VD9el2wJEasrv187u0Wox9wOnETbPg3Cj90+j
	 qd6j0jF+3/VKX4H7q7tvzZ+KcQoNIWBu5EnFqGi4gthO87wtXlw7CA7LQrstPSYO9SlXn
	 w6e4gbe/mTseTpfmt47M1bVaHFXz2ReWTMBIm9jP2c7xTXiEwxYN7EXs3Glr0Uinncr+4
	 ZYU8noQTdGK/fsKWd7xW+Zyf5XxRh8nI47Q5fHwHVKhr4plpBg5OOd6XDblpJFj91MQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 904231F000D9;
	Thu, 24 Dec 2026 16:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129181;
	bh=zxA1rhnM3Re6azv4ApcKrGiK7WyD3DBLOV9b4N29IJs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=CnLpxiscMIdvenbJm89imYq0cmIBYVLgWr+vyfu/sLSCP/GHT57T+Hu3VIQfUnOEK
	 3JLWDJ3XjQRg39PujhWfeBqsxl4nXm0Df/n7REgWrt084rHve7OjQyqsWy3Zwkb2jv
	 mhTHng0M0rNNe8rZmp9eGFHCrkM5NX+ndQ8OZ/vx9YvABtH84Ed+7dn7VxorI/lVjH
	 A5FQfR5hh7wUzhTR5PdMWKsLFv3f4O3urazDmDgSSxnibMnifvWX2qHtLZ5fLyNgm1
	 XZBvUkmagc38pt9QSCbuB54Woy9kitZIoBNOAgc2OqRfySKQUqlOZr4+HHPUnCwCcu
	 Jrt15MLj45z2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22270575EF;
	Thu, 24 Dec 2026 16:19:40 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Subject: [PATCH v2 0/5] arm64: dts: rockchip: Hardware enablement for Cool
 Pi CM5 GenBook
Date: Fri, 25 Dec 2026 00:19:37 +0800
Message-Id: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMyw6CMBBFf4XM2klkEBV/hbjolCnUR0s61ZgQ/
 l2qy3Nzz1lAJXlRuFQLJHl79TFsQLsK7GTCKOiHjYH2dKyJWuQD2hgfs8dRAsd4xyEr1o5b1zT
 n7kQdbO6cxPnPr9tf/6wvvonNJVYebFSQkwl2KtPTaJYE6/oFK/61UpIAAAA=
X-Change-ID: 20261225-b4-coolpi-genbook-dts-1fb5f3389729
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798129179; l=5014;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=/iYPQUgamGG+PQyXwFH8qPzyJf+Aqi1CE2bow2zwfOg=;
 b=c3tM9sdt3OeH8LrIIkLuGpmy+oXp5NDXcL3nqU6MfykTzBV7s9pac4tCymruJu3nDsX0FWyM0
 wCmapXTnpB/BqiMkjoWjoXoKKS5XJROkCSqSaT68qx30JC1eygZ0vRi
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
Reply-To: Pnut@vip.qq.com

Enable five missing hardware features on the Cool Pi CM5 SoM and
Cool Pi CM5 GenBook laptop carrier board:

1. Mark RK806 PMIC as system-power-controller on Cool Pi CM5 so
   software poweroff shuts down cleanly instead of rebooting via PSCI.
2. Add the Hall-effect lid switch (GPIO0_PB0, SW_LID,
   EV_ACT_DEASSERTED wake).
3. Add the GPIO-controlled stereo speaker amplifier (GPIO1_PA6) and
   3.5 mm headphone jack detection (GPIO1_PB5) via a dedicated
   simple-audio-card ("coolpi-genbook").
4. Enable the HUSB311 (RT1711H-compatible) USB Type-C controller on
   i2c4@4e in a safe sink-only 5 V / 1 A power role with dual-role
   USB data (device and host via DR_Swap).
5. Enable the three RK3588 RKNN NPU cores and IOMMUs on Cool Pi CM5.

Changes in v2:
- Added a cover letter and switched to b4 web submission because QQ
  Mail SMTP rewrote Message-ID headers on v1 and broke series
  threading (per feedback from Heiko Stuebner and Krzysztof Kozlowski
  on the companion RK3588 reboot-mode series).
- Removed Testing and tool-assisted development sections from
  individual commit messages and consolidated them into this cover
  letter (per feedback from Krzysztof Kozlowski).
- Updated USB-C reverse-orientation SuperSpeed caveat below (requires
  dwc3-rockchip PHYSOFTRST coordination rather than a standalone
  phy-rockchip-usbdp re-init).
- Link to v1 (split across separate Message-IDs due to QQ Mail):
  https://patchwork.kernel.org/project/linux-rockchip/patch/tencent_FCD6A53367FED165354B496CE9885D380D05@qq.com/

Testing:
- Static checks: make ARCH=arm64 W=1 CHECK_DTBS=y and dt-validate -m
  pass with 0 new warnings on rk3588-coolpi-cm5-genbook.dtb and
  rk3588-coolpi-cm5-evb.dtb after each patch.
- Physical hardware (Cool Pi CM5 GenBook RK3588, Armbian
  7.3.10-edge-rockchip64 via equivalent DT overlays, 2026-12-23):
  * Patch 1 (PMIC): RED -> GREEN verified; poweroff cleanly shuts down
    and stays off (even with 5 V USB-C attached) instead of rebooting.
  * Patch 2 (Lid): 4 consecutive physical close -> open cycles
    verified (evtest 0->1->0 x4, gpio-8 ACTIVE LOW, IRQ 94 +8 with
    zero bounce, logind/UPower tracking, eDP wake from blank).
  * Patch 3 (Audio): tested with companion ALSA UCM2 PR (alsa-ucm-conf
    #971) and PipeWire 1.6.2; in-phase pop-free stereo speakers, amp
    gpio-6 DAPM 5 s powerdown, 3.5 mm jack GPIO_ACTIVE_HIGH plug/unplug
    auto-switching with 100% silent speakers on headphones, and clear
    internal mic (MIC1 / lin1-rin1) capture.
  * Patch 4 (USB-C): 65 W PD 3.0+PPS charger strictly capped at
    5000 mV / 1000 mA on both orientations; GPIO0_PA0 stays pull-down
    low; host/device DR_Swap works on both orientations; direct USB 3.1
    hub enumerates full 5000M SuperSpeed on normal orientation; warm
    reboot U-Boot UMS works on both orientations.
  * Patch 5 (NPU): all 3 Rocket cores (1179210309), IOMMUs,
    /dev/accel/accel0, and vdd_npu_s0 (700 mV) probed cleanly; with the
    companion upstream driver-core SYNC_STATE_ONLY 2-patch series,
    fw_devlink 0x180 errors drop to 0 across 6 controlled HIL boots.
- Known scope boundaries and caveats:
  * Cool Pi CM5 EVB hardware and full rebuilt mainline DTB boot were
    verified statically only (physical tests used DT overlays on
    7.3.10-edge).
  * S3 suspend/resume (lid EV_ACT_DEASSERTED wake in S3), 4-pole TRRS
    headset mic (MIC2), active Rocket NPU inference workloads, and
    dropping regulator-always-on on vdd_npu_s0 remain untested.
  * Hot-flipping a USB 3.1 hub to reverse orientation drops to 480M on
    7.3.10 until dwc3-rockchip PHYSOFTRST coordination lands; a host
    cable already attached at boot requires one replug after tcpm
    PORT_RESET.

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- Hardware investigation (with human physical testing), DTS/DTBO
  authoring, and static validation: Antigravity CLI (Gemini Neon),
  with earlier interim boot logs from Claude Code on patches 2 and 5.
- Independent cross-vendor static, safety, and privacy audits: OpenAI
  Codex (GPT-6 and gpt-6.3-astra, medium; PASS prior to submission).

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
Ruiqi Liu (5):
      arm64: dts: rockchip: Mark RK806 as system-power-controller on Cool Pi CM5
      arm64: dts: rockchip: Add lid switch to Cool Pi CM5 GenBook
      arm64: dts: rockchip: Add speaker amp and HP detect on Cool Pi CM5 GenBook
      arm64: dts: rockchip: Enable USB-C sink role on Cool Pi CM5 GenBook
      arm64: dts: rockchip: Enable the NPU on Cool Pi CM5

 .../dts/rockchip/rk3588-coolpi-cm5-genbook.dts     | 172 ++++++++++++++++++++-
 .../arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi |  35 +++++
 2 files changed, 204 insertions(+), 3 deletions(-)
---
base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
change-id: 20261225-b4-coolpi-genbook-dts-1fb5f3389729

Best regards,
--  
Ruiqi Liu <Pnut@vip.qq.com>


