Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798129161;
	b=Tc1ET0+ynYvE2KkK5lHpuQBy3wAL+fbiFY4W+Rfa49oP/HgjmOluru0lKnAYs81n9BlR
	 45imn1La1sYk5uRTWbOx8iz3KB/q4Gb/17cmEsQHWDoG7pDV+QJkK6bvAt643/PvJcBsw
	 a6bjfMvfs78vguHiOCusTzzSEINbPTapFxb8UBb+rA0kDv8Ogqy9lJJGbldryqwQTlzYn
	 ZZ4e1jkx0Y+rfVNCIHrxLv0bEdhZ3c3dxkLJ03WitastzAu4zVURfPdocK9p712avuZ9I
	 nyf00ZMWTcVBBxB68WdrrOfDZ8IdoVsKDqLd24oJBCLQFql7hRIzhGKeZEJFwjrAVjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129161;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+Dh/cKl572Fz+gkaA6DQ1+RD6JW0/0hWidI5+g/AAhg=;
	b=tLpZqwU8FioE4USmwRbDPI/i4I+hbiX7Np9/EUQ0x5gkS4PCkhZqa4APlEbEBtXjx73L
	 msUZ1wdeEj0LcN2CjumJoA6Q1WeDTaC9ccoWW0TnIUOcTJY5VegDdzohhNnMOWOiG/6OA
	 4ZkHTyt52UZs6ENq08T3fKByrvTgZ0U4zYvnS0pRBK5i4ZQzN2lXvnHlT+3BFppM/Occe
	 LVhkXyGPZuv/kNNkeBFjlDywclfyLBfOXeAIXAQ+GHPn2Nz4sCnzq1rqhC6Qb70mPtD0W
	 1MDyZT4M4lcrfGSBvQ4vUtsiXr6GH+4hcFjjWX0W8fdFn9ir3kmxXqimGTn3v6F1B8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGPw7ACv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1182B606A336
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 16:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGPw7ACv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798129160;
	b=iK1zNVohLtPgaMJe91iLabOgbB0p0VBXfPmvNpmuTpEwlvZyP/JuIIu1da+6Jeu2cuWC
	 RwE9y54UMktkNABLMNM6q2g3uc0kWS07aVqmSg6OqKvqgy4J8me5SxIeFjvzmxMWDnqpO
	 BqgdQ0R8djhMt8sFJKGBmA+/phAjmnM+o8St7BXeweG5o5jyjBzO/iUQWzs01sdZunWEf
	 5PD7ivnVOt5+81DwoR2QnR36ysgpAGMl2XKcxvaEW+MPBYQw80Wl21tFe1XZA0T2Omoj2
	 BypOBOJNQ5YUrluCxICxFo5XqBm57Rv8I3zlW8PisrhgSGiak395y2i1n79l5vGGKVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798129160;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+Dh/cKl572Fz+gkaA6DQ1+RD6JW0/0hWidI5+g/AAhg=;
	b=bcMC8VG6N0qyM5otz6KP+XkK0auxXMMfVRFhj9m7NJGScRwqtshLAIC1BaFyX4VbpIcm
	 DHrwdq5tTa84Ki7N50i0MSa4fjobJjDabYcRCfTV8HUr5629/x6yH1IMLUVNMZ08KsuPb
	 7xeogEYZYKY05GV7blPsiIf1WbA3GJ9AVCOi4qqgLWraEHJ6OG3gWg+F4W4vRyqWvOA9M
	 DQEi4G/dqSwmfThDbfsiZnNa295hQ12cZbsPwJIbzm3LOgRTaIS5Z5jc1q2baBXU++9Kx
	 DPZKjiXgwu5mzsvnycep8mqjMT8Uj8iTbaRBCOiO2hU33HWDHKtRX/sAxUQ1bEx0KzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3FD161F000E8;
	Thu, 24 Dec 2026 16:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129160;
	bh=+Dh/cKl572Fz+gkaA6DQ1+RD6JW0/0hWidI5+g/AAhg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XGPw7ACvb9sYbX6UxwYnitPymPwtCrtucMSFMCKGL2jQR3+ZG073j+p23HMslfCGA
	 ks5qKT0XayR/wbcqHrxkFifAUl1BULcjxhCftj8WTodHErpK1KqLVGs6qTn1su8Rp/
	 htOyhxyrWp1SJRPY3u9YiQs+AA47Om534hgtZG39TNMmCcJcy6sE9JRP9d/ACGBxT4
	 CTWYTGlyDN7dUyW1IvyeTkA8CcuukwEomUvgjUnuZc2O+heH9XlgxrxSt08ddkjxH8
	 eDc2WTTwsfmKBmlw/88JRodQwrMXi0AJrj2Yh6v3kh7oWVNyiFn0KoK5Ky/nj4YEas
	 DwboapLoFzsAw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C1E8E57601;
	Thu, 24 Dec 2026 16:19:19 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Fri, 25 Dec 2026 00:19:19 +0800
Subject: [PATCH v2 3/3] arm64: dts: rockchip: Add PMU0 GRF and reboot-mode
 for RK3588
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
Message-Id: <20261225-b4-rk3588-reboot-mode-v2-3-0135b767204d@vip.qq.com>
References: <20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com>
In-Reply-To: <20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798129158; l=1777;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=w4cwnf3e3Awnr8Y8YZuZ5WOKa+f1WAEG1A9u36N/mMo=;
 b=7Na/aiFy+3SB6T6B7vidg+Dg1RxN/9aTTVDv3AXl7HnYzF89RjflcVNotSObtiWwAJ7fxWbHq
 NNB0JfEj+w1BTqMYzmwveulpcWpMhLiAOUSop5ypMwgd7eGUPgXgCrN
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
Reply-To: Pnut@vip.qq.com
Content-Transfer-Encoding: 7bit

From: Ruiqi Liu <Pnut@vip.qq.com>

Add the RK3588 PMU0 GRF syscon (0xfd588000, size 0x2000) and its
syscon-reboot-mode child at offset 0x80 (PMU0_GRF_OS_REG0) in
rk3588-base.dtsi.

The 0xfd588080 scratch register is fixed in RK3588/RK3588S silicon and
shared across RK3588 boards in upstream U-Boot
(CONFIG_ROCKCHIP_BOOT_MODE_REG=0xfd588080).  Placing reboot-mode in the
SoC base dtsi follows existing Rockchip SoCs such as px30 and rk3308.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index aa69fd379..4d4b926a1 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -11,6 +11,7 @@
 #include <dt-bindings/reset/rockchip,rk3588-cru.h>
 #include <dt-bindings/phy/phy.h>
 #include <dt-bindings/ata/ahci.h>
+#include <dt-bindings/soc/rockchip,boot-mode.h>
 #include <dt-bindings/thermal/thermal.h>
 
 / {
@@ -574,6 +575,22 @@ mmu600_php: iommu@fcb00000 {
 		status = "disabled";
 	};
 
+	pmu0_grf: syscon@fd588000 {
+		compatible = "rockchip,rk3588-pmu0-grf", "syscon", "simple-mfd";
+		reg = <0x0 0xfd588000 0x0 0x2000>;
+
+		reboot_mode: reboot-mode {
+			compatible = "syscon-reboot-mode";
+			offset = <0x80>;
+			mode-bootloader = <BOOT_BL_DOWNLOAD>;
+			mode-fastboot = <BOOT_FASTBOOT>;
+			mode-loader = <BOOT_BL_DOWNLOAD>;
+			mode-normal = <BOOT_NORMAL>;
+			mode-recovery = <BOOT_RECOVERY>;
+			mode-ums = <BOOT_UMS>;
+		};
+	};
+
 	pmu1grf: syscon@fd58a000 {
 		compatible = "rockchip,rk3588-pmugrf", "syscon", "simple-mfd";
 		reg = <0x0 0xfd58a000 0x0 0x10000>;

-- 
Git-157)


