Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017873;
	b=CH7gcJq26rbOwyT+k+HgyBCe1+kYUZ/OXBdiK3b6tchxM4qhu7rfQlNWdnFA4NMQ2qjq
	 IMLL+rVDQYJtHv7nU4U3goeEFGAZglvjaQ4jfqMJPNaZxj+/bUFvBaHY1IL0AKSBhy+Qw
	 jZ2wuZ1Q78p+/SxottGfor2+6OOGKaQj0DnaYjpt/ZYIBWWkFURQcWEHAfG//43IrASG/
	 hlWSIcZ+CWKwFy1x3upsMcRbdc34yrWnjw7Yra43/JsOdh3uMod4IE4GaW+VNlW321IDG
	 hD6chkUiAwE+Y+YLwH30CMYG1H7Lh/5/Cs/3wZuoqdHU1Rstf2KrRqLP7Yb2IIaXyWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=05WeM7pjXtSjCNuPCq+0IO6m9IJ7OkeL/m/Dce8oUc8=;
	b=1zj90NxMKsUzk4ByZku0QJ/IQ2xvW4b99+bvGe5OH+I3VZBdpXh7UdX0kFWzIfs2hAlA
	 bE+SD5wls3NgatkUEXFcoFKu+jtpYu8EfSHo1sQ2po3gtBqY6MoxfqotTL1Bp0jCXysdS
	 zEHupKB/0HtI5nc0ZimRgvXSMZ8ehe+peBrq2EaPpsnUKtuMHqhnxmCsw5rkaGBOZyswT
	 sS5eCt3LwXBszt6NnhiyxaJwFOkuLDnfXhg2ouIPP15jj4GLN8Gs5IGtyP05eTt4zguI5
	 LdI+Qoo+8yLAZ0zsbQDNQw4ZATjCel220SX2eKQw7WOts4xyuwGvoIyJtxN4pRGC0PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="T+/wBoFc";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D8F606A333
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76D8F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T+/wBoFc
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so1039409f8f.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 01:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798017871; x=1798622671; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=05WeM7pjXtSjCNuPCq+0IO6m9IJ7OkeL/m/Dce8oUc8=;
        b=T+/wBoFcOIsGM6k2x+2pX6gXM/nVlwwtmGBAW2/oLWXu8eDRAXGgLo108QG56k3n2D
         KYrW+cfr0PTkBbxPg9s9zv2WU7SGaTkx/4YiUV4yIf65QkJUK28zpMGo7PCB5pPw1Vr8
         yY3p7+X6aFiEZAEdiQfX2u/1v7PAfU2sVjhr1GeoeJhHpDcvhtgra0ei/v0bOUAIPl9o
         nPotstfQ4EYrCmAVArJ9MrbdvPD7PhuT3LcKI2R618oU7w1TAHL/M3x/1IDNGjRCdB4Y
         qX/GK2AytUJHiXGKZoGOJ2fG3Q0opnKvkdGmimpAEQuJluLZu/tfaipcFTsAYSHCw+K9
         Yigw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798017871; x=1798622671;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=05WeM7pjXtSjCNuPCq+0IO6m9IJ7OkeL/m/Dce8oUc8=;
        b=nTQErEGqG4kZ73s7qCuJRvqcL5nkKjFoL2Tq75ZhEyZvr7n9prTiAGkV4UR9vxSc2B
         CRmsbuWfQsfQPmOwecFR4sUIMlaGZw39GsfM2qe2G5EDkxi4yaZXAKLt70EHTPMRNAjU
         zBvRwmXEdJXsgiF4Y6nbuFAJatfzYtoMN2tUpcXGdX7RShUvHwfjXw9BcsqVnHWHQaMj
         MaouXZaWZngoAW+60HRO9mkZAm3tXkfX2dAqrXlj8LsFch6G1XLtC0pM48BOGe841Vrt
         +8DmJsDaBZycQSzy9fhCo08PHsWqbN7LzibGKsLitt2kqX4m+P5AwvQuevbg/RJT3obR
         kt+A==
X-Forwarded-Encrypted: i=1; AL+hErEcSv2w+PHK1G82iVUlLP79RrlEG28pD7RvIUV70aBuq4A4O9EA1YHmE0trlJYPfOTq+k6RXaY9MejY@vger.kernel.org
X-Gm-Message-State: AB4q+uH1kanqVlCjLFrMuN179ONxUHzseeAI55+j2lx2LLI+h6BxqCiC
	E89vWt4+x2nIIphzPaS3F5TlPkM9mRoFcNYeBrIxj/TYx+RbeVYjjpQYtYBbFtyyIZE=
X-Gm-Gg: AZFdTZcEgIFTJG+XmkGFvGrzXhDPlUDW7VHyu1fD4NFdaBl0EfA+mxLWzP1sKnJoW1R
	2iTFeva1HHIzkSvQtxEZOujchjMvDww73LGdBOEiKLJ1qHBpFxPSHvlMNZsWgYjIr1UhCWJAVyV
	r3WT/1W9vwFFoLozFx3yCIQwA+fD89nrw/ofg5Czp5MWzTlLQK2YdG5MzK0Lg5aXnh72vZwKKeA
	ZYbCu3d8SayIL/vMnfmfIjsstn8L7PKXfdPXJCmRoQ7iiAeNzZl/pm66kJIi/QJoOCusZS1CsmH
	eJrzTWyPh8o66qJblPt3ft70Wjzi4S/WCS8xBIs6nv8MsWG//6XlSjvczMmComrJdVsBi6MGF+e
	NLbWGSWxXuOtSERLq+JnnZ85VZm73wCzSKmnG3yXSCCs/egP7AZe63nEKp0lwriP6OaK/J8E7uj
	rGD4unCXphqATQSjUJfJwCsMnw/eFTsB4vO4etbVgzlb1gsrV6W+UGX5yjfEECRSbNoy7GHQlZG
	IZhM5wD+loPsp+yKmz2tsYgmJl4PU0XMcHuvwKE3UO2AbcMMWl0EGHlscau8pUtSzTUbY3tWZWH
	8bnHkA2gB/NJiHjy0lBljqwsm8Wd/HEJl3DuuKM8K27AKSg4uf3lT7Pi8kPaktFHEPDBNH9Xykp
	QQNsLixN0p9U=
X-Received: by 2002:a05:6000:4905:b0:4ef:fa23:1529 with SMTP id ffacd0b85a97d-4effe8bf817mr9436056f8f.20.1798017870532;
        Wed, 23 Dec 2026 01:24:30 -0800 (PST)
Received: from arrakeen1.home ([2a01:e0e:1001:b7b9:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm14000558f8f.34.2026.12.23.01.24.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:24:30 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Wed, 23 Dec 2026 10:24:15 +0100
Subject: [PATCH] arm64: dts: qcom: sm8550: extend the AOP merged region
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
Message-Id: <20261223-topic-sm8550-upstream-aop-merged-region-16k-v1-1-fbedf360fa36@linaro.org>
X-B4-Tracking: v=1; b=H4sIAD6TK2sC/yXNQQ7CIBBA0as0s3aSAqGoVzEukE5xNLSEocak6
 d1FXb7N/xsIFSaBc7dBoRcLL3ODOnQQ7n6OhDw2g+71oLQ2WJfMASUdre1xzVIL+YR+yZioRBq
 xUGwNVMMTjdEnNzkyNjhoxVxo4vfvdrn+LevtQaF+F7DvH8Vnl8aPAAAA
X-Change-ID: 20261223-topic-sm8550-upstream-aop-merged-region-16k-33297f7e35c7
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Sai Prakash Ranjan <quic_saipraka@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2671;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=1GQDjaFOG5IzOtiYaSRr2zlIdNYUe6UxGiEF1cFfOas=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrK5NE5+LuYdbsawECGDQsE5931IUW8iVuhGMgl7gc
 CuIPEa2JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayuTRAAKCRB33NvayMhJ0e8QEA
 Cj9hw6RjSoAh3ZTa95DEG49tgA+ov8KKp95jd4YV3alSbBLZg8SktOwFPmaZJevN7Q4uFrpxQ1U254
 /ezlPkmT8ga+E77Ihxe5ESKyXO9mstHu5P1LRK6zlF+i2E+ZMhpvATX3cQqDvdNGueEPi2ZxhKUlXl
 Rz72L/j3S6qA6hH8vDr98eVbaBytFDGDlWyyq4C/KC8cpufpWg9d4uLXXHoCNXnThLIM6tIS1+nlUY
 dbhNG4ZXdgfkAlqYSpB1dhdzlGI29LCaQp8RmdDxseeH73aLYbVBxI0Wjfe/f0ZeBMfXoiqPMPkUkT
 T02LBnicPPBdjf4GoyuNKvAZpZeHuTljecKjo01p7DDltsuW6lhOofFHeh9F5XnF521+mPMaRfjWo9
 Zgw+wH1o2/WAWwWH0in2aIsSgNT/C0OmP62EtxAhnrzYrguJMo0C/G9Yfyfu0WZrFCO2JGjwzs0kXC
 yv3aZgE+PyuO4hEJR4ileyWs5nVIeOcV5SJuwLPgcJ2G4hcetn124a1EYxdA9OZ6sqE8xaMdrPImHC
 s8X77d0zYQHwzkWuitG8yDBi6PwAZP/DfqOzEMCw17C6KDrgOimObL1YP/QFBI1t8bBS+VBHpIxJv1
 X5m08nrujLfEHxvhrqfwsfzWEQZ6iY4riF/KET0vytqFh8F/y7127WTWojQw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The aop-config-merged-region is 0x74000 bytes long, so it ends at
0x81cf4000 and the range 0x81cf4000..0x81cfffff before smem is described
as ordinary RAM.

On the SM8550 HDK (UEFI BOOT.MXF.2.1.1-00309-KAILUA-1) the first 16 KiB
page at 0x81cf4000 is protected: any write to it triggers a silent reset
of the board, with no oops and no significant entry in the TZ log.
Booting with init_on_free=1 resets a 4 KiB page kernel as well, so the
problem is independent of the page size.

It is only hit when the page happens to be handed out, which depends on
the page allocator layout.  With CONFIG_ARM64_16K_PAGES since v6.16,
change [1] shrank the pageblock from 32 MiB to 16 MiB.
The pageblock holding 0x81cf4000 now starts at 0x81000000, which is in a
memory hole, so its migratetype is never initialised and stays
MIGRATE_UNMOVABLE. The page is freed as an order 0 unmovable page, and the
first GFP_KERNEL | GFP_DMA order 0 allocation takes it: qcom_tzmem growing
its pool for rmtfs_mem, at ~6 s into boot.
The page is then written and the board resets.

With 4 KiB pages the page is in a MIGRATE_MOVABLE pageblock and is merged
into order 2/3 blocks, with 16 KiB pages and a 32 MiB pageblock it is
MIGRATE_MOVABLE, and with 64 KiB pages the 48 KiB gap is smaller than a
page and is never freed, so none of these configurations allocate it.

Extend the region to 0x78000 so it covers the whole page. Reserving only
0x81cf4000..0x81cf7fff was tested to be sufficient and 0x78000 is the
smallest size that does so.

Note sm8650 covers this gap with the same size, so it feels fine to align.

[1] commit e13e7922d034 ("mm: add CONFIG_PAGE_BLOCK_ORDER to select page block order")

Assisted-by: LLM
Fixes: ffc50b2d3828 ("arm64: dts: qcom: Add base SM8550 dtsi")
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/boot/dts/qcom/sm8550.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/qcom/sm8550.dtsi
index 03f6d40edea7..309fb161d844 100644
--- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
@@ -876,7 +876,7 @@ aop_cmd_db_mem: aop-cmd-db-region@81c60000 {
 
 		/* merged aop_config, tme_crash_dump, tme_log, uefi_log */
 		aop_config_merged_mem: aop-config-merged-region@81c80000 {
-			reg = <0 0x81c80000 0 0x74000>;
+			reg = <0 0x81c80000 0 0x78000>;
 			no-map;
 		};
 

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261223-topic-sm8550-upstream-aop-merged-region-16k-33297f7e35c7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

