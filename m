Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408710;
	b=3JrJ+F6QYi+GSpJfiKsf6XbGwyLZ+VsKXzyr3Rw2N5pNMrfMeTTrCXbUg4FqvTfw+iwc
	 DAQpWMBT+ICaau9EJSIgarngL9cMu3NTfALK/DfkLHlcztjXFgntC+xOZ6Wu9qxr8naoa
	 SorHuFdVDnr/UxIklRza9+sN2BR+k4wStzLEfKlD9ay+BT6oQmO2bxt2VS3DB+V5nU+vk
	 yB3NFoCh4Plziy2OqxrPINxx8geGwbbQDBbtbuS5AUQu1ky6zu+kr9j6pyIZ3J/LM3K8t
	 n+8AEgguXx0l+MczVbtESTrjh5x9fabBWozNcYplFyjbcC5PC/N3NFltsFWUGS5dC1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XqB+QnmWu+YkWcUxmFEAmgpmZQOGUuX0FQFaLKDWaEY=;
	b=IZUN6JnGmDFhSkqp1xN8WDIIzR4kOrly+4pRGmRBZU9FXD+kIvmvi0NCXv4kqDwBVPbg
	 s+GOdb0jwgGNUdP0bR0VIhxeRwdrTdyuwDyeDNUunir7iOmDZRS6QkMsA3hXPgpiSYlRM
	 aSI8jPwch7EAgOuB8uRMChH/GZosjmLwReccJupm558/CTgmLggflSnVXUXBGOoy0INZo
	 +2be9Do4McceJhWflzFl6S8PLIRQh1ow4Ra2yjMHwddOKoPSq9gENrvKXIpRyRB5+/8hQ
	 xOfBiE6KUcJQt+mRDbEWrBX/N8hEo+aS6OyiNDk8jUshHVEgMKhGOOK+yzb2F5INi6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xP1ZF27V;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D84606A6A3
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D84606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xP1ZF27V
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1181905f8f.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408708; x=1798013508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XqB+QnmWu+YkWcUxmFEAmgpmZQOGUuX0FQFaLKDWaEY=;
        b=xP1ZF27V1neOBL2IlajoM5dogk5wa9Sv/K6sGeJzesP9Dq3Ck0RASominlTpoNQfbX
         9qe1dbJMy3zxV6GL+cP4TAXQJD0bErv47tbT0+dwvQTZiIRBlYtE1McLZ9E1t1GqmS0b
         6J8kOxJQQ+QSkVe78/hH8EhD0TtFPNNyzzRVAPsDr0158BGRk5J3lKgpWDsIBj74qeVX
         is0mwncWrPjqFNAsxDHS63pqkobVRF4zICiJk8+Hk4eSN1Y0kbKG9xAt+ocXwMvRwabO
         O81Z3ajqMf9XZ3sOEWuja1iaFY/x+Aa8biMuAbNa4qj37aHImUVWYoPBta0RyTnOclVB
         +QZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408708; x=1798013508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XqB+QnmWu+YkWcUxmFEAmgpmZQOGUuX0FQFaLKDWaEY=;
        b=VBb29WhnK0Z6nByvdllG2Y7ELitAxBkngkxYof9HzG9fnqCXoMG7Ud0c7DVFDdSUKk
         EaF7M7d2GUn94BOsdHRbkJ7eWVnjlUyIHTUVb43vBd7RGByyHwq648I4CjvLJCFfRZUi
         BlkKFiB/Rk8RtCIoGnDBl17zZOTpl7EgPEiO/TtaA8r0hcNkwQ0CYDOe4o/VyJx+6Ax9
         1GJr60HY3GgkxjCKZKCTrId3gO/qpUuD0SEhrIq5bnP4RSNHSc+x5cyBdKLcKdC6HwZQ
         N88+FcjVde6pqdKBWfDT5wVhgW5BmyBWDvRJxNVOrjyYLFSPGruJIEtQPiLRmLx0rXUy
         2/fg==
X-Forwarded-Encrypted: i=1; AL+hErEadx0BpLfVWyhowIJE/q2ijlD2FQgj+CHxR1wiI+ANYAENj9PIPtj+R8TglzeXom/wW7gOn7aoyhpJ@vger.kernel.org
X-Gm-Message-State: AB4q+uG3sorBUg8i9k3Y9KwY6AUWo6U3db+Ce8rrytZiqyp8M4Izf2zm
	rUdV2lfvwcs2RfZZr1g4v95ObbcwAcYzukD/DKe0kN51KofT14ZJ2USi
X-Gm-Gg: AZFdTZe7bX5HgFDY8OBRyINnReyNRsGky1zWbO8wBQFgkRJPhreexh/f+qYCmPpY2K5
	1AWyZ12nnkYpREE/V/d2EuKO1+e7w84v8Y4mRdJRGjbuW9/Qk0xD0d0HC4RREZKc6Lkq0zta4PS
	h830YZG5Dyf40efwUlcO2RlQ58B1ZC/1RZEjJct0+Fa7NxFfnHTRRtKCxMxfThKz2ZJfvfyZN6Q
	tTqhd7uYjl3nECKUec2yPNO+UHDFmwoV6O/efmMbauF2npcIv+5lB3xHFd1uad2w2hRn/8samOu
	4TQMeEw07E3lMgs/E4w7WPWwrfQ8pppqZQ13jDRzXoDc6r7VXa0rNWZzxLPz5Q3AlCtptACgRSK
	qXcf38YLEB2uDIvo39GP/xzPjL61nZVbPYl5ksGqeFNiDxLCNwQYvsMOT2OLZiC0mLgcW5Sa6KV
	MbkP7oQ7EvQ95Gdsz3cxTMe6rQTFTNemJYZNClYqgGPF6li7f8dO0g+S0+5iXShotFc+W++DjHi
	oRNvkK4Z1Rf1A3QxBnnPm3RXVP/tlmoW5iBs9legIzLb0S86PQIiI7Srf6UutwsArQ3j5oobqch
	vB4XJnLuGPk0DlW/a0hhrG6hY/6MDontFx5Vf7g6rWXbnhsgewkvUYwfBrfp5iNqj4ZRYsYbIce
	agfPD4cX41rapymdc/Oen
X-Received: by 2002:a05:600c:4ece:b0:4bd:8168:edb5 with SMTP id 5b1f17b1804b1-4bd92c72b01mr35647245e9.2.1797408708521;
        Wed, 16 Dec 2026 00:11:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:48 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 04/13] arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Date: Wed, 16 Dec 2026 09:11:34 +0100
Message-Id: <20261216081143.2332759-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

The NPU's MMU is the same v2 IOMMU as the other RK356x MMUs, which all
use "rockchip,rk3568-iommu". With the generic "rockchip,iommu" it binds
the v1 ops and their 32-bit DMA mask, so on a board with more than
4 GiB a page above 4 GiB is mapped at the wrong address.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index c366f9cd1..9d618b91c 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -601,7 +601,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5

