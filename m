Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797915158;
	b=B/qN20W8NgD98vP7KOROojwbpemN/oizm5GpKUcIG7U1oaRct61mxg/ALR7sAuAUrqzR
	 0LJb3Ucv/6wi5ZNa7eWF3ZWyhhNybbhJPXLAe19t3i72ITZ1I1hj9mCRO5yaNgXIKwk4b
	 6zDG9w+1jO3fksNQnm1XLW7bVlzmYkkdRzJ0KAo0A91Qh/ndcrhHTqfWZ4pp9F++UAUoh
	 L7VC/B5U0uaMe3TbmeElBv5PlCvnSZUZ8nc/XtaFwCrJG9JA6Ohigu3IWiBofAbAx2xH2
	 ZrA9f5jcwrhfgMqJyh6WaAd0fZhGmrkFz1HyBtHK8nFEkjHnIJtyt2NP1rYefwNCs0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gNeOE5iZsxvPuHjN/kcvjAuTbPBUwlkQ9+wr1gPMBK4=;
	b=Qk53zyl2jxiWehaHDSYvcrHrg41m3+L6Wi63MgX1vpPhZTlcfd+6/hywswPbWySfXpUD
	 C3oHhnLP/78ZLOK6JsTApNasaUPmh19g2kumPmAfr8jT5d503a/FTU7CLov4YjaciRN9E
	 gNMgrSs5a2dEL6OzuaA1b2iYrTTqXduEy5tgFFhnnQumzECPq/YP5BS7/a/NyNnKf9L0f
	 7FTSMaWHlbKNDdevQqTWcRl/yoI3z//OT+WEctFVXIZ36UANYowY9Clf1jMVS81nguat2
	 u1xC/mcg9UikDn5Sb0x3zGon/mn4ksgDC1otf8xULuO21j2cJAjt1NNBRfixL6qp2Mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKlCR5y2;
	arc=fail smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BB9606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68BB9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKlCR5y2
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso376367a12.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 20:52:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797915157; cv=none;
        d=google.com; s=arc-20260327;
        b=T55+A9XFBTx9+jsl5+gKKo/jsHuDUk4na1MjZi5eGyer8PVLhi26eH2GQAx38CYQrk
         bIRvyDci0F4Xi/tkW0r83ih39VXqK5ZInhePxv1wIfLCMqYUnLKP+zd+6lM+gSchFq55
         IwokVU8FXTVe9NCe+oWJoWtEc+TwCMbSgnPBUHSvLbzY6H2DebOeH+0G3HDCg18FJo/E
         SNpUioVUO12+9xm8ky46x1v+ohfCWcXMNNA/ApgWma/YkmO3VPLtZ0vCXCR/g7xsxW2A
         SfyRpG3rrieY/MemaZWk3K18vTGGvOGY0D+/WVGgq0FNeGkYI2meuLlGL3+r27HbOPQS
         lJkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=gNeOE5iZsxvPuHjN/kcvjAuTbPBUwlkQ9+wr1gPMBK4=;
        fh=4QWCViD7BEgWD3xUWI5ipE3GRUg+WwyvLVnGM6XqzmM=;
        b=IZlAhHHlDYYqLS3XrI/PDWsOPmARSIVuqAs/UWqo+JbA8fg6jameSaMBZmIo6wJPMR
         yDvbHK+FJbzivrHQIkHE9UZ1hwNxVg8wRa7v22w8M0gTKXe/UXEPvD2k8t9+en3oh1p9
         taZ7uHmFABX0w6yBu0mu2SjGNvuXOpan2fS2toG9XeRU3ep1hKYa43cXh2lbBUQ3A9dy
         +l1tx29C5R9HsdP+nRKpqzUmhexkKsX4royjx6bjg7xA5wXSgUCiroq64Am6uu1uu36G
         55tmKifpIhdswmlz1emtwoCD1SH14/Jd23zROTT7XBkQBO1upSExtPspAuLuAuGNRMey
         ymfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797915157; x=1798519957; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gNeOE5iZsxvPuHjN/kcvjAuTbPBUwlkQ9+wr1gPMBK4=;
        b=XKlCR5y2QVgBNkk2Sf0FhjY7TQiE4YyL+W/1GQoQr+CgETljixo2wtJZ4oYaunIVZm
         eMl9pEyO8I+cvwAQXKKJY7TJoQQH8Kh0LbLSwncPlYTIw68I/cmzSKcIadndVbwsBrXv
         DeA+1UggATIZ3uKTmn76sLFRmk8mwreNCnFEve7kq315E6pmHxQ/ArLBdL0sLtCw5vfT
         qCDHfgTnNgRGdGp0k5IPia2CL/Cc9RzEoAH5wrori4ZctTjYzbaQ1VKsTO1yG3SMMv3N
         +tojlhHqMQKYRQOR9hKjNMmVk8OZFyC5MiYfPrLMeUiOnF+izpnM5oMxD7bnQGjsJCAQ
         fBYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915157; x=1798519957;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gNeOE5iZsxvPuHjN/kcvjAuTbPBUwlkQ9+wr1gPMBK4=;
        b=qMIcwlEIw635rZkBlxFUJAoje7eGzcjSbc4CQaEjKTHIpKGwmuNzZ4RRhVxl5U8zQ3
         LMHnOn9bWWlTen2P+R5z7yqt02Y0hzp8DnDLErglaOuBkaO629K244xfy+LYfyQKw3Ep
         lhMPh7XHFlFCeoBCvWs5hFwkUy12mFIxiuCZjnS9crMiaXiOUdxO0K4h9i83T/MKLB7e
         r5/QKrQlsoA+wM/7pKXXMoWh/ASGFLxYXLr1wGTnuzFjfEaYnR/+cSb44qp7fY/eCeJt
         OO4ZJLtzWp3L6q4tD3G01kuWDKVwvAJ+ZTeML08vD4QeuojdidFxKZqXxQjimB9Pwnqg
         Skrw==
X-Forwarded-Encrypted: i=1; AL+hErHBw78v3kRNTWuk4pTVUbmNSrBKffIn2tQ90RFpIOZzhfNY0MtsJOG0q6gMwrUgKw+5ZyL12kc05PT4@vger.kernel.org
X-Gm-Message-State: AB4q+uHvCNkSnHNO8nzvdKsM+dTIlqqXH3MDiGAnt8Rkzgzv5qer/L+1
	oI1vTcj65Aj9FoZcY/5EC5vAtLvSLfWJzRj5kFWqKYJVQIJBBdt8GaqJo3OuwiMPQK2Xd84Ox99
	PqTb5CpqWCdjnyS7eNvc9uCLDBMOf9Tc=
X-Gm-Gg: AZFdTZd3rghuja4GV1fE1LpphwfuQHmsDU4Yu/AmH0N27NifdmAPY+wnrw3kLl9VCnI
	Gvoa9u96ftq1X7hLaqgHZeovl/F0xAsFdNgsBtTyXuGkO6dr1kic0Zrlr2iQPb8fHF8SqtCyFNJ
	z1wj9tbpjOuQHgXWIUDv1krY9MRJzRzc5z9zPuq5hXUws89q9mkp6iL+Pz3sTb63n/ur705kiUq
	1st7oBEPljD7MWmIttlQKq6Lw7mSlHoeqDf0kDF7ALmJlVpcOf21hkEn8/j8A3e8s6Q2PJZ/bqZ
	Hp1afj3FFhPkZ1NUIwcoQxnr3XyIjvMr1YM+EocjCtHaf/ttrifSA2uO78PCCeVS0o/aG4L0Nxs
	93rVSAwBpJe7LuG0ObQD/MoRpqLUCltqCuepZ2qbpchSDoTXZREy0dCAxRZknWPEzbu3cONp8om
	gTaz1QaqwyZQfq2qpLNDEV4C5RMWZ3Hdy8COnn0qcXt8e8QqvFpxBGmigJG1tm0DEj0H9AGzUF8
	AA5h8+G6EJIyLdfZ682oJEimbBTEbsg5nEM7lr6qKpGEy8RjrFHuep/Def2tCrykj1f2BSAviDR
	GT8+Uw==
X-Received: by 2002:a05:6402:2b88:b0:6bc:ab23:9489 with SMTP id
 4fb4d7f45d1cf-6d2ff4efab6mr434804a12.15.1797915156723; Mon, 21 Dec 2026
 20:52:36 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 20:52:36 -0800
From: Coldboot48 <fpestudios48@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CAKtGcbnYUDf-4CTXs--XD-bOLEf_Rfszgg1kHAN27LXOYn+tJg@mail.gmail.com>
References: <CAKtGcbnYUDf-4CTXs--XD-bOLEf_Rfszgg1kHAN27LXOYn+tJg@mail.gmail.com>
Date: Mon, 21 Dec 2026 20:52:36 -0800
X-Gm-Features: Aa3M54puqFGQt2ZwIEFkIbQDdF73UnDZgk3iwjxur2lJxXyTUnWEnc1E5SVhTKA
Message-ID: <CAKtGcbmRC-HKXRbcCF8PnZAbXy8i-RhB6=UZPsFAK1thTeGK6w@mail.gmail.com>
Subject: [PATCH 1/2] dt-bindings: soc: qcom: pmic-glink: document OPLUS OTG quirk
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Document the OPLUS-specific boolean property used by the charger
firmware to require vendor USB properties 17 and 24 before OTG host
mode works. Only boards that set this property are affected.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 .../devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml       | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
index 16ad4f5..60187a0 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
@@ -65,6 +65,12 @@ properties:
       The array should contain a gpio entry for each PMIC Glink
connector, in reg order.
       It is defined that GPIO active level means "CC2" or
Reversed/Flipped orientation.

+  qcom,oplus-otg-properties:
+    type: boolean
+    description:
+      OnePlus/OPLUS boards need the AP to set vendor USB properties 17 and 24
+      through the charger firmware before OTG host mode (VBUS output) works.
+
   nvmem-cells:
     minItems: 3
     maxItems: 3
-- 
2.56.1
