Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798260986;
	b=Yu/y3PfQHA2OU2RAq7duPU+DiHQx/gjAXlnqNBGDhFun0g4A2D6mSxe826vH6eJCjhP/
	 KUlec7jjNEuPj5j2zkbASw8Q7rv2q1lxUkoqriTf2BNjCgTpVfR/SWvrNR8NpN4jbZoqc
	 j+EaI08NGX/24nDARvwfik1q6338ZN+wqNOjRDA62NwdXWwVTiCFcGTwExloW2M2OyeOB
	 0ZjfqYFFkkkbn2M24JNdBWYKs+kqJvC9ORzdhj3AJ/ieEiGER0D772o4jqMRstJGPmIkP
	 3j3f313clJbGIFi4bIRgK5Mp8W6h7fOSIj0z64pM9lgtizD8NK2N4A6dPaxgDgEjqjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260986;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=D0amRP7hp4gTImRC9qcLytd0bfxszRpfIGvO2myykAk=;
	b=e702xCxAHWzlS0oTxkLhDItFSEge0lz5DILQ0FJDcD98O7ia5xPN8RziYQPYfnTwabdO
	 jiYKVzlNJqBndyIel1XxuKkxIpE71VQyVuQUQGAElPYr6BOm0LmFDg0mePWanZZLNIJgR
	 w2J8FzntTo78SMbvMyMlzUiJq3jEUVo99GLe8fpL1liMpRYU1CGH0iURSOA0Gk9bG7oXL
	 kU4steT0UCfF4m/v0M/IrAOoHmbkjagSf5A0UHwDNenW5YiFOaCLhu/W4SaXrNrJfQXzg
	 xkH7XMNe1hNBB12THB8JnCSVV91tAcgkzdLau9C9XhskV4v7J+Hx/0YpbXATIbu6QHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtfsRc61;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B1E606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 04:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtfsRc61
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798260985;
	b=HjAmuTCZdVg5Eh1IZBPGNwnB39w03uWt/Z3uA75WfDFKZ/6LpUoHtiDLUssIAz3RRqEB
	 Nomd7epS8i+wKzU8VIjRXDb5A/5os3XbDxCj5zW8FKdwJjcdlZeTg4qCZwiWwdzVfdAmS
	 Ar5TKcUM7ggTkv1r5IPyJDCB5a0hQs04MVyxs2vJBZfq14BUUej7yN2mqsPyAqcC7EjGu
	 eG/6YWop3Q1taqQcaSM1xfgVvDXkT71ncrXcPptx0H/1FZpz0JSDWVN345UQZo2LiGPtm
	 dr3asLBNPi+DZsPvD2yw/o81y74pgydaT2CoWPBOwTEaGVf2FVRMILGFOGybQZLqCkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798260985;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=D0amRP7hp4gTImRC9qcLytd0bfxszRpfIGvO2myykAk=;
	b=Q7xROZJV147P/xjEaKHkJ7PgtewXmB/LhVQ9VEF/nsTkT+TLAxo7prsmt5wRTGW2tlQ/
	 Li0P+Lhsvq/EfSMoeoLuePoxMU7bNSVtxxR0iNgh4I98OAAru7gjvzscd2VJ3gOPTVPhf
	 ZUCTm28/wYDr+1IqiV1+wM7pdiRIgtHBuYrAHyR8k7hJ7xoWoHnAIEkKDrqBT2mis9eQG
	 D3tAX52IMHK9YgGno43dE8JLkjDmiSyguJOUaXZYIUGT7gCOxAHCt63mH0UyXnzZTzd0i
	 iJotNWHLXWGvwQxZ3pakr58CoiJ/wHlqMCmy8u+GbCMCoYR3yUzCiqaGjs/bgVG9EAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 090B11F000D9;
	Sat, 26 Dec 2026 04:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798260985;
	bh=D0amRP7hp4gTImRC9qcLytd0bfxszRpfIGvO2myykAk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YtfsRc61XukeK1fHUHClHngGEVq8qs8aXTyWZ4ckVFh54rGJ2l2ghywDeR0TLe6B3
	 Kn3uTw+Tsha+TAPO7ywrJM5ictA2phMhb2EIEU7lah9W6WdvxWINr/MrQvf/YaT643
	 5Ksv1aXDPtPIrshoS13WB1BmfUlYx2Iy9Grc71DynGLRUnbDaE/ocyl7qdCN/5QT1H
	 Zi6/3O+jENzu/mF6A2lfTyEYo2l7o69i+sJF5LnXwxXy2DGrRqHpXK0YZtaVzVYSHy
	 P5AeyT4d/PmNkuQlU1I64tnzsyNY0+m0Ejh+a8cuPD62HVEXhgM76b5fPa+sMAQ9F8
	 uAHTddjEyu6ww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A66957B36;
	Sat, 26 Dec 2026 04:56:24 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Subject: [PATCH v3 0/2] arm64: dts: rockchip: Add PMU0 GRF and reboot-mode
 for RK3588
Date: Sat, 26 Dec 2026 12:56:22 +0800
Message-Id: <20261226-b4-rk3588-reboot-mode-v3-0-30ad3125cc6f@vip.qq.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4WOyw6CMBBFf4V0bUkd3q78D8Oij0GqgUJbGw3h3
 23xA1yemXvPzEYcWo2OXLKNWAzaaTNHKE4ZkSOf70i1ikyAQX0GqKgoqX0WVdtSi8IYTyejkAo
 YOgRZK4Ydid3F4qDfh/fW/9i9xAOlT7KUENzFmuWzHNNo4s6jTYtRO2/s5/goQBL8Ox6AMsrOR
 SWaugFWqmvQS76uuTQT6fd9/wJz+be05gAAAA==
X-Change-ID: 20261225-b4-rk3588-reboot-mode-b2f9e2c6d0e9
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798260983; l=3140;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=ak/wrQXWJbODvhFpy5dtSQfrqEYQznbjc72s2DMKcpg=;
 b=1nPgkC30reaiV+BxLbSbdIknSnHb6+FSk7m3jtVXMQWeSTyDCre1eBWhp6G7HWQMCkrmEyhfJ
 8b+FgGJHsA6Dbbdu8bQ0WvXM86h4jIh0gVQy3ZpjlukxS2uVyq3GZi2
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
Reply-To: Pnut@vip.qq.com

Add the RK3588 PMU0 GRF syscon (0xfd588000, size 0x2000) and its
SoC-level syscon-reboot-mode child at offset 0x80 (PMU0_GRF_OS_REG0) in
rk3588-base.dtsi.

This enables warm-reboot boot-mode selection using the existing standard
Rockchip reboot modes (bootloader, fastboot, loader, normal, recovery)
across RK3588 boards sharing upstream U-Boot's
CONFIG_ROCKCHIP_BOOT_MODE_REG=0xfd588080.

Changes in v3:
- Dropped v2 patch 2/3 (BOOT_UMS / mode-ums) and removed mode-ums from
  rk3588-base.dtsi per feedback from Krzysztof Kozlowski and Heiko
  Stuebner.
- Link to v2: https://patch.msgid.link/20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com

Changes in v2:
- Split v1 patch 1/2 into separate patches for adding the
  "rockchip,rk3588-pmu0-grf" compatible and adding BOOT_UMS / mode-ums
  (Heiko Stuebner).
- Removed Testing and tool-assisted development sections from
  individual commit messages and moved them to this cover letter
  (Krzysztof Kozlowski).
- Added a cover letter and switched to b4 web submission to preserve
  Message-ID series threading (Heiko Stuebner, Krzysztof Kozlowski).
- Link to v1:
  https://patchwork.kernel.org/project/linux-rockchip/patch/tencent_E35C5AB2C2C4E68E1A852560293A9DE6B509@qq.com/
  https://patchwork.kernel.org/project/linux-rockchip/patch/tencent_BE3BE1E6255C34B25CC4068FEC855B60F709@qq.com/

Testing:
- Static checks: dt_binding_check on soc/rockchip/grf.yaml after
  patch 1/2, plus W=1 CHECK_DTBS=y (dt-validate) on
  rk3588-coolpi-cm5-genbook.dtb and rk3588-coolpi-cm5-evb.dtb after
  patch 2/2 (0 errors, 0 new warnings), and scripts/checkpatch.pl
  --strict (0 errors, 0 warnings).
- Hardware verification (Cool Pi CM5 GenBook RK3588, Armbian
  7.3.10-edge-rockchip64 + SPI NOR mainline U-Boot v2025.04):
  syscon-reboot-mode bound cleanly on pmu0_grf (0xfd588000, offset
  0x80) via DT overlay and rebuilt 7.3.10 DTB; warm-reboot persistence
  and U-Boot handoff at 0xfd588080 were verified across normal warm
  reboots (BOOT_NORMAL) and the earlier v1/v2 UMS test, while
  bootloader, fastboot, loader, and recovery modes were not
  individually triggered on the live laptop.
- Scope note: Cool Pi CM5 EVB and vanilla mainline kernel/DTB boot
  were validated statically only.

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- Research, binding/DTS authoring, and static validation: Antigravity
  CLI (Gemini Neon).
- Independent blind pre-submission audits: OpenAI Codex (gpt-6.3-astra,
  v2) and Antigravity CLI (Gemini Carbon, v3).

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
Ruiqi Liu (2):
      dt-bindings: soc: rockchip: grf: Add RK3588 PMU0 GRF
      arm64: dts: rockchip: Add PMU0 GRF and reboot-mode for RK3588

 Documentation/devicetree/bindings/soc/rockchip/grf.yaml |  2 ++
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi           | 16 ++++++++++++++++
 2 files changed, 18 insertions(+)
---
base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
change-id: 20261225-b4-rk3588-reboot-mode-b2f9e2c6d0e9

Best regards,
--  
Ruiqi Liu <Pnut@vip.qq.com>


