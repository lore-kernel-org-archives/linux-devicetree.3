Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798129161;
	b=N5jV3Nbr+E9RZBOINGC6H9heddMrSEXMW1/SsWFgdttqnr7r4+hK3Q6U2VxPsIMDvsnr
	 CO7B331CGlUDchEBNT+2+KGjdPBlEUGc+xWf9+EdpPhc7eKYh57ryBgGkx0JCgTDRgdKA
	 XSqWqXvospj2SGDt5g5pczUWXuEKm0g2l2i+0X5vF+32+wrUdV+rkkzh/euZYoAUPn8DQ
	 QeaD8YFEpBeRv1ZfnalBdkmBulurftJCNiBuGFFGnCSjdKCdD+pNeMLrEXCs5a2yAgMch
	 z54oeJEWvmySEtAwmIm6Volg/VhYaVKrOpo9LSaQhUvYJWKPRRPtotb1w9GQE6LKALg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129161;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=RrMXkpPrmfMlw8vKjQEmkYrGBXub2TVQc4CfYmaYweg=;
	b=5pWWGGo46DkoDJ5/Yp0a3BjUVT0kSYgxbqogHa8kQIdDFKrheo3vgN0dyH4QpAz4oBSi
	 8sYn0uUDt9kYciyz9wz7YCVtwhK290erD/Zi3aUujFqeZ3D5ujZjB8FjklTx2sdMix/oR
	 aTQjKHPDnNnutqulOcPVL2RZ2sja7uwiP5Eo/pliHI1U8RzFr7O8iJ3/FlBhOyg9JhXfU
	 cJV1WTYBf3gkYyf8D7v9a+GWeifUYnVPEWa2O07u0FQ1xt/2teav/Xrcj11Oi8B5RjP7W
	 NULOIadY/day6MK7qWLMJcVvV07hIbfhfk71XvZtKXnCI8R6luuLm7oVu9nlZM5PAZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXjmUCXa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F198606A324
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 16:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXjmUCXa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798129161;
	b=asmTjPq3ZUAXJrmobP4eXzWeTpIFUvb+hOURqvEm0C6ayRzyfG2kvPct2I+ScLCuXCQQ
	 7fzFJeIyVtqrYF0P2VtOi0BhMiNm6h1ihWksn2bwb05kdgvzVxGxwACOwbASS89T4pwW6
	 5x5gz2HxdSUzS/hwo6+oZD/omJiCb23TThR1jldWGVbbgDWf9fd9Ueb1xYCB1i/iMiudj
	 OSZ34HtcYGqahZmkacVRCoK/kg2fD3NeFhj+2qKGqnC47wGOQBjmzO0U3stDb9ZXKYUhK
	 tVk2oiPeMkUQipG4nmCXKSbwNPyT9CWs2gE5vHSb6CXkoXYALfbJ46MvX1NBkp+6yPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798129161;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RrMXkpPrmfMlw8vKjQEmkYrGBXub2TVQc4CfYmaYweg=;
	b=MlTgIv9xcA5ZaPlTiwKI3kRwpUT1wGkw6kSHhOEHE4HWYW1Vb6czPM/MaauxnNzr7mTv
	 FsKJ72BTkvkMtisflgcxiB3r+K532NQZy1/A5+pW3XD7Cj7xQUHjtD3hOQ6HWxZQhRYi4
	 IppLmV07Qbt+wsjBFF4auCsqFAw83jONlaldWyYhZ56242w6MmLupqT42Rs+x0hEByn61
	 K9hqv+aWFDuSDLf+xyNJ607T4EuZO26huZvR14FcdTM/Q8+06bnJyaSvvLmuXy+2p2GBP
	 qniLJBvPM2HdQ9a4cLfijFYCEpxqYpk5xJ0FCMsJrzJv0AUOVhAlUMdUpO/ym9HkeXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 93A931F000D9;
	Thu, 24 Dec 2026 16:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129161;
	bh=RrMXkpPrmfMlw8vKjQEmkYrGBXub2TVQc4CfYmaYweg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=iXjmUCXa2Ejq2JIjzwExNP8Cm6dPd+sgYY/UOwkwGYWryUxhXAezqxZ8HdLVKEjnL
	 kHvdZ3CHorvcuBbCOSNCQa9I01ZYLR+A2g16moINiTpJbkdA+t5ctGJl/8fPG5aiaQ
	 BEL0hfa6de2Kzke20PX98rFajQRP1FJaL+nClylml2ieQz3Hl2So9PYgkdcQTTWol7
	 w8O5NONaw72I93ExzB0JggJZcC3C7aP3eUx2uBJlCwTZY08sFKCNJILLYlawOf/uE+
	 MtxOqCZpe5PjK7unI3jOCeIViByOA/nJ32x/Xy+1LjMmOH9G/1uO9P0kCXTss7eMNl
	 jHRt5a4QXcZaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5CDD575EF;
	Thu, 24 Dec 2026 16:19:18 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Subject: [PATCH v2 0/3] arm64: dts: rockchip: Add PMU0 GRF and reboot-mode
 for RK3588
Date: Fri, 25 Dec 2026 00:19:16 +0800
Message-Id: <20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMSw7CMAwFr1J5jaViaNVyFdRFPi4NqAmyA0Kqe
 ncSWM7Tm9lAWQIrXJoNhN9BQ4oF6NCAW0y8MQZfGKil/kjUoT2jPE7dMKCwTSnjmjyjpXlkcr1
 veYTiPoXn8Pl1r9Of9WXv7HKN1Yc1WjQx0S11Wo1mFtj3L5TpaUWSAAAA
X-Change-ID: 20261225-b4-rk3588-reboot-mode-b2f9e2c6d0e9
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798129158; l=3157;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=0Q5E4DvzhTj1Avg6ZqHfq3y0C1EmFlbgXtMaFya+t84=;
 b=MlD+V72aLGiKlGi9LNeUCL0Wa7vvTtGV1z0VxEAq2Kqp6bpgKsYgR13Q8ldr/voYCfo+L7paT
 hkkSRz5ZlVtCJi/i8kGy5gfHDufxtkAAQ9VhdGJydRDCWUYZWVi2Hhz
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
Reply-To: Pnut@vip.qq.com

Add the RK3588 PMU0 GRF syscon (0xfd588000, size 0x2000), the
Rockchip BOOT_UMS reboot-mode constant (REBOOT_FLAG + 12, 0x5242c30c),
and the SoC-level syscon-reboot-mode child at offset 0x80
(PMU0_GRF_OS_REG0) in rk3588-base.dtsi.

This enables warm-reboot boot-mode selection (including "reboot ums")
across RK3588 boards using upstream U-Boot's
CONFIG_ROCKCHIP_BOOT_MODE_REG=0xfd588080.

Changes in v2:
- Split v1 patch 1/2 into separate patches for adding the
  "rockchip,rk3588-pmu0-grf" compatible (patch 1/3) and adding
  BOOT_UMS / mode-ums (patch 2/3) (Heiko Stuebner).
- Clarified in patch 2/3 why BOOT_UMS uses REBOOT_FLAG + 12 instead of
  + 10, matching the existing upstream U-Boot Rockchip boot_mode.h ABI
  (+10 unused, +11 BOOT_CHARGING, +12 BOOT_UMS) (Krzysztof Kozlowski).
- Removed Testing and tool-assisted development sections from
  individual commit messages and moved them to this cover letter
  (Krzysztof Kozlowski).
- Added a cover letter and switched to b4 web submission to avoid
  QQ Mail rewriting Message-ID headers and breaking series threading
  (Heiko Stuebner, Krzysztof Kozlowski).
- Link to v1:
  https://patchwork.kernel.org/project/linux-rockchip/patch/tencent_E35C5AB2C2C4E68E1A852560293A9DE6B509@qq.com/
  https://patchwork.kernel.org/project/linux-rockchip/patch/tencent_BE3BE1E6255C34B25CC4068FEC855B60F709@qq.com/

Testing:
- Static checks: dt_binding_check on soc/rockchip/grf.yaml after
  patch 1/3 and patch 2/3, plus W=1 CHECK_DTBS=y and dt-validate -m on
  rk3588-coolpi-cm5-genbook.dtb and rk3588-coolpi-cm5-evb.dtb after
  patch 3/3 (0 errors, 0 new warnings).
- Hardware verification (Cool Pi CM5 GenBook RK3588, Armbian
  7.3.10-edge-rockchip64 via equivalent DT overlay + SPI NOR mainline
  U-Boot v2025.04): syscon-reboot-mode bound cleanly; "reboot ums"
  wrote 0x5242c30c to 0xfd588080 and entered U-Boot ums mmc 0 on both
  USB-C orientations (exposing eMMC to host and cleanly returning to
  Linux upon eject; companion U-Boot CONFIG_USE_PREBOOT=y patch sent
  separately).
- Scope note: Cool Pi CM5 EVB and full rebuilt mainline DTB boot were
  validated statically only.

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- Research, binding/DTS drafting, and static validation: Antigravity
  CLI (Gemini Neon).
- Independent cross-vendor static and privacy audit: OpenAI Codex
  (gpt-6.3-astra, medium).

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
Ruiqi Liu (3):
      dt-bindings: soc: rockchip: grf: Add RK3588 PMU0 GRF
      dt-bindings: soc: rockchip: grf: Add USB mass storage reboot mode
      arm64: dts: rockchip: Add PMU0 GRF and reboot-mode for RK3588

 Documentation/devicetree/bindings/soc/rockchip/grf.yaml |  4 +++-
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi           | 17 +++++++++++++++++
 include/dt-bindings/soc/rockchip,boot-mode.h            |  2 ++
 3 files changed, 22 insertions(+), 1 deletion(-)
---
base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
change-id: 20261225-b4-rk3588-reboot-mode-b2f9e2c6d0e9

Best regards,
--  
Ruiqi Liu <Pnut@vip.qq.com>


