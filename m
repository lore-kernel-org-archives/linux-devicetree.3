Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125111;
	b=Ir9xxRRr2g2qcQuVG2aeM0WiXz2f4IB+O4O5/OwPAIQY0H93DrBcWc44UFRLwDH3dgHK
	 b/+a0EIerazwJajWzS5nNuQcd/O3cPJIkaZU3La02IemsKgFRcBqiQUOE043BUhHP7B9E
	 QcE4P11iU3MYJoJFRZ8f52/+0z97/i52fKY6+VpZ01Ggd6YtdZMQmQUNimpKYQGzr2ZKz
	 qH/4tCzEDGwRa1Flab864tHmIjZSuzn6cT2rLUc0bXBXALKQBerYT86MeDnxqr5P+cJE2
	 meGcdCMMaxzfeVkWe5dgF/H5bYPvEW45VWaNoKXKBE68xLKhQiidsFEf0/aa6onLZEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3vSdC5jGUzwjqvRGjc7c1oGizGXq5swNRp8+Gfx9Dik=;
	b=d9kN/ALad2TMKwTKPX+JSLPXMiadsXYbs9oMcQLhNMKjL25SX412U+a0Yi1Vd3NIWLUi
	 5pNhUOZ5DmhcmPAxHUZaXrsjI/Kv+rLPwCw7cnSui/7/uoFj7b/bG90uGOYcJg5+Mq8qb
	 wqnKITSj9Sxu13Wa4fGtmUturqf4EukZk/a/t//VO6GE+zRvjUAa6CXji+gzhJW7tXwsA
	 9qySl7e0aEqLEa8o8Fvpjwx1HsMR/slZRVS6T9siKCTAq/bzQrmrVlc+YmqK+QxuL8od1
	 Xey65JVL/tojvggmnl2MRiSpEkznj4IUPcQ8UevTgK6kwdZy9A+H7CaISNq5EitKnKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtyKOw41;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A6F606A69B
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 15:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12A6F606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtyKOw41
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so2817585eec.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798125108; x=1798729908; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3vSdC5jGUzwjqvRGjc7c1oGizGXq5swNRp8+Gfx9Dik=;
        b=VtyKOw41OmC+VmzZTwlb+6YB1tzHI67bnS+Iub7UmYlziiLNOR6vkFbXWWXYGj9qkO
         0I68mSZrsToOuEXvaYp5V/n4XzHoIXVwujT/mv3khIy8HWsMyP0hVo65pV3iFh59uW8J
         yxtxfRnXOoVul0McXb0Q99daonp2/V/Q5zakVaaOPDd6iogHoh9hFLnxVToCQKG4KVqL
         NjNrAmW1iwKx2FxUSC87d7ilk2QAr3xVWmay1z4Y+7WzKMnYSzFSeq7AHNAiiclMDodF
         rOqeHaZrTPftGmOQ90107rnVgiLdw0qxrH0IRSEKWr4x1vOjKYPDTo3rN7HAwohMbGoT
         /eBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125108; x=1798729908;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3vSdC5jGUzwjqvRGjc7c1oGizGXq5swNRp8+Gfx9Dik=;
        b=GbgXZj16/AvQIofeXW8OGI5q5eOCXAtqRsxuNAneLA72NBSXB2phP8jbZh7RfqfSml
         0sLWaedujpiPGCvtT2lO/5+VKb+Y2G+emUIiF7mniQGyFG1G1BCHBPZP1UtNaE057bhf
         cwJmcMrmoHp3rAVD75VwPpCnZSGT7+54yR/GmsoFhwDer0NeHW8P5Ns2elVhskPAkF51
         1tl+Slo8JvEd37gAj+q8CO3wXl8n26gzm5xRz6k9MvZfyWOtMyWwUyxASZKEKt3SdN7F
         z6rmTlBDhRGtlrW81Vrh3Rvz2eDKzopq7zUwFJheDqVlROSmgskJy2G5CrahLJX563/s
         ykCw==
X-Forwarded-Encrypted: i=1; AL+hErHyzC96OQbDuLCIuDdH0UGlTPEIktOIRoUHuI8SYnxSdPfyg8Rj3UDl9vjek1oduyEszSThqtPT7Ha2@vger.kernel.org
X-Gm-Message-State: AB4q+uGb80XjZisQRJsj2aGxQkDO6jb01pqxB6/rRt52FSGrDTVKb632
	4yns+u8DX7iy7DaYFuT1v6DybI2u/KWOMoRiP8YIyf8WttIKemBAxMcj
X-Gm-Gg: AZFdTZdYasf8vQs9nWKhTGj4w1b8wAR89EJhwmQ8azTgKoOTJR0x6S2HH0dRgK9IPOQ
	yEI4AfGccCbAHl67keAmYL43kBknVT8TnrPbWZ1A/EXqbe9tfJDY8kSfXtckCGBnaODHiXNrCy+
	sA2j0ywCcgBK9NW15jTqO1v+fl6dQcsqcFcqKWwT2ITq9zfxEaAm0KjAzWu7tQwSr+X9/V/5mgC
	CjQ+NBt/1LiJ3Ukb3lYctfTg6cwqUHI1ozx1nwj10jkwhqQkJw2coEW+RbDHqpyp2u3Yi/5foep
	6au11nt2TfaBtYRyqm8w544mzRenFz+e4+TxnlyH7YdHJoDEiZFFXm+JWhXj+b6fiBLiOJR9bTL
	ShnZSb8TWS4wN1CXIzx0EI9rptcVIwKgwEUQRE0wC0CZiQfZDaLRULxMrYiY8xWB9nA7yWEJL2Q
	n0RH8VRPa1qbluuS4Ku0r7xky2bKljbAR/21qq/tAvKgOK75T8GosVEw/vmgVdKE9/0QWhWULpi
	9HDbfkuRDq4DlAIFea25QUe5n7VGbseugK5Zoz9BewcU5AOsMEmN0+sB0BC1OFLshhND6oxHctd
	Xf/2PKl8r1I1fJNTy8p0rgF88dfjSguXzIvjy5wxcv7yZZJF3d+GjHFWL0+t
X-Received: by 2002:a05:7300:6c2b:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38b27aa668cmr13181084eec.26.1798125108090;
        Thu, 24 Dec 2026 07:11:48 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm52429379eec.18.2026.12.24.07.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:11:47 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 12:11:37 -0300
Subject: [PATCH 1/2] arm64: dts: qcom: sdm630: Add interconnects to the
 MDSS node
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
Message-Id: <20261224-sdm630-mdp-opp-bandwidth-v1-1-1784b7bd0b46@gmail.com>
References: <20261224-sdm630-mdp-opp-bandwidth-v1-0-1784b7bd0b46@gmail.com>
In-Reply-To: <20261224-sdm630-mdp-opp-bandwidth-v1-0-1784b7bd0b46@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, 
 Dang Huynh <dang.huynh@mainlining.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798125099; l=952;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=nra+eTvONQnmmt/MqrxbwjY3+7gV3gm97K93NlmWJrw=;
 b=XsbJfLbu9ZR3yW2FAgbeAzjo/PkREgoCv1N2zpiDSqtCyDzaXXXtmWf/9wnpJGuLG0Dnd7gSH
 6mvV7dWmHEbCJFtEAa5rpouqng5J933YZQ8OlKWlIGtLDgGYt8GLhNL
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The display subsystem reads frame data from memory through the
multimedia NoC, and the CPU reaches its registers through another path
on the same NoC. The MDSS node describes neither.

Add both paths.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 327a8049f707..517462eb7489 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -1596,6 +1596,11 @@ mdss: display-subsystem@c900000 {
 				      "vsync",
 				      "core";
 
+			interconnects = <&mnoc MASTER_MDP_P0 &bimc SLAVE_EBI>,
+					<&gnoc MASTER_APSS_PROC &mnoc SLAVE_DISPLAY_CFG>;
+			interconnect-names = "mdp0-mem",
+					     "cpu-cfg";
+
 			interrupts = <GIC_SPI 83 IRQ_TYPE_LEVEL_HIGH>;
 
 			interrupt-controller;

-- 
2.56.1

