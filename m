Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524008;
	b=CN7SEJlTXqEQ0rR6Duzoh3xMfFAbVREa8Jh4i1YKnIi3+xMl7Z+Mfy4blXQM8xlZBFJK
	 sl5/TuV/ZI1MB5NS+y3P8yv5ZJvziLcYs5IvnIpXzuhPJczX6rFRGxkhbUecibpcc3x6n
	 ZdBkDx8lWxQzLClrxXgZKuDFAgDu8QrJb+AwhRXPT6MDnOb3iyTSESSytwtxBIC+P+b/R
	 OXR3SIfCwnPNJ3JrNwwIdG2mAqPxOewofFbwQZrYyxWDJYlxUB1ZubLaDhI5F7/RC8afc
	 kNPu1QtzWaYRia/5ztM4x1lZMjn4s4oktR2OrsRY1LtCdHiZMDkDe79YW9dA3q0FNmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524008;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DM/0hhPo94hrM6dSMmY9rhMEI1P/DW9O3LGRICHRZZE=;
	b=xRrqwZcFtHMosQVi1mIUT8tUvjEtN86xkk0DWg5LNWzEiqDN5WYYDuW5haLzd9jg3GcV
	 cpTIagLdBJ3Aa+hDFGcAwL4dcMwU90M/wFAEyzqK8yEheGZ0uqd8KzT1X4GxX+GUeYACb
	 zjjSs0ITG7m72ImP87c9skYwO08FS4ijSuFLl324sLp7jaBjB2V1zaPv7J1h77XwnUfk3
	 HhRRWJAiPzpGrmjoFZgQFsG37AdCqDJ5VEomAPI5uBk73C0Cl/fTH/pJC1LmsSqumwbOB
	 OPLF5h+2lemt3Ff2aDBGe+a1KKgnNIu43n9NRaP+gEkP93lxLtedvbqGm9XjG0fdytw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHIaZOBh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E199606A323;
	Thu, 17 Dec 2026 16:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHIaZOBh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797524008;
	b=eFuuyrl31KpiiawK+fIdrqH9mSoBX8TuKQ4XYtZ+dsR7/9vvr/vBv8ta4GLVvRXvloWh
	 Woa/F63GVol8ESr3FdYMcCEyiRGjly65Y0Dz9psyEbQagkS64BV55IdTIczeORVnHzvDw
	 stXJx+c39hrsBw7PvJf0StThbxlPw2Ieh1CuX0deeUytudgG5PmETutbCR4tPHn6Vvzmr
	 erzjXRAjHqL3J0EKLcrw4RJXiY1KcLpWqxXcome8B51to6UF9bQY8d/1azuXVVKzbunaP
	 PIcprBJ8xGFT37SGr4qh1kXwmVDz0vIxXlAgSLa89WLOZMnbVqxn9ifpYWdf/3CCWWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797524008;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DM/0hhPo94hrM6dSMmY9rhMEI1P/DW9O3LGRICHRZZE=;
	b=xiqixXzJ2uNNJBRwPKJSq/0xYE4OY72+Bx9p1bL26QWyDUN6nM5hXOr5i/Qty4zGogwt
	 ErQxctntgmS+pddVzg8hhr+40CTKsztvV/AdMX0RdYLgBtHhVLMND8fl8e9obNTD40Qjo
	 y9BNaYOhmFnvFedJ2JLBmAMme0F0RC/AgwFbxA0STmsHsyVsR5ga/f97+pNvolSCmQjfN
	 pUNMpGbocMifk++KnG02l2wFszTpkL/EBZ53zEXUYV98P/CIx5zC+clWdQDP0frQ/AQWy
	 eE7dqiZdigfpI/mVSaYd+b3g5b8xyAdH6000Ik1VeVCHvEhm5rkKRqYo4mwC8ync0Iw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C3D91F000D9;
	Thu, 17 Dec 2026 16:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524008;
	bh=DM/0hhPo94hrM6dSMmY9rhMEI1P/DW9O3LGRICHRZZE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DHIaZOBhxDnmx/C27/3TIhjHGxQwoTTZf1Z6Hv5+HNqF1ZQ7AzaMm9vo4xHBW2mOd
	 01jsyd7qyOy/RX8DmCK9uXPMAUyYGdt1umkbhLnPODffog2rcEl4q6jo+IXL907fUE
	 24gcjYiUodHi3QmaHMR39UlQlvlimWtOeFbkYhaGUNMM9iaLWs2YKFotnLX7qHXV/q
	 vbnsRPFfP5P4K14BVNBifIk1eBAVuJbjjpFZaXrMosZnw0O9eUz6AOH0DGHzu+RTaj
	 NNkIBV7LEoToBbce9Jy8fu/41whouUtGSfXkHJT2/HV61PfnrOvBLLXjvsHvrQkcWf
	 tc24kQj5sJFtg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2E79154DAC;
	Thu, 17 Dec 2026 16:13:27 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 23:13:23 +0700
Subject: [PATCH 1/2] arm64: dts: qcom: build the Ayaneo Pocket DS DTB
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
Message-Id: <20261217-pocketds-fixes-v1-1-3768eb15af77@gmail.com>
References: <20261217-pocketds-fixes-v1-0-3768eb15af77@gmail.com>
In-Reply-To: <20261217-pocketds-fixes-v1-0-3768eb15af77@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Teguh Sobirin <teguh@sobir.in>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797524004; l=1010;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=ioKInsfGuomkIz2rlJx1Hof1hjKrP3YI18ZdcD/dmz4=;
 b=991bVVDxGBsFfEtJpSIIan4BM7WuAjg4naCXMo20GHzARpxMllgrM/2x9IOmgAgfog2vu7IKm
 NAofa/JwvIeCb3+mA1OXb0jvqvjLrQVO0H5Fjmbo3+tN5hpMXN9TxbT
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

qcs8550-ayaneo-pocket-ds.dts was added without its Makefile entry, so
the DTB is never built or installed. Add it.

Fixes: b1d387319cdf ("arm64: dts: qcom: qcs8550: add basic devicetree for Ayaneo Pocket DS gaming console")
Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 arch/arm64/boot/dts/qcom/Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615e..b75e3c122a38 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -273,6 +273,7 @@ qcs8300-ride-el2-dtbs := qcs8300-ride.dtb monaco-el2.dtbo
 
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs8300-ride-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs8550-aim300-aiot.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= qcs8550-ayaneo-pocket-ds.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs8550-ayntec-odin2mini.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs8550-ayntec-odin2portal.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs8550-ayntec-thor.dtb

-- 
2.56.1


