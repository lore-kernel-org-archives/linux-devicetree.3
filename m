Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451965;
	b=PruMDCJ9NV6CRSn/rQ4ui7QkLW9LE6hzqyYm3lEuGzpMiPkDah39sBKaZP7YLYPKtG2q
	 J+2v6xkTCDtTCfgaCSsDJ96t2+Vk+eAHml5/XT8hWG992SsEVbCxq8HXoPOVjj4ZOeFug
	 2cxE8AZ7DMwL+NIn+x48Un+7MpxjlWUxHWXRO60q8HXhQjDN4vC16HcbXkeL8zUwIEbLQ
	 qlXmIXgkpsQbvgw/DIGXMe++U8s+rRr8/gLmn3J9gyNEcsdr786UExa49XQzgARQ+D/Bu
	 mqfvdgIXodtBCUIyYyZQyemvOsKSW9VwU849Vvb2JM6Clqd1jA8v29giPQVSKDdW+3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451965;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TmfQeaOU3+IRWkuLeYVKukwuH5VIzgNvA+xofrd0VxI=;
	b=As7WoMyD1Y2MiO9qyqmwB15uRM0vIuoIpTVkHv/7GLnNluA2OZVZF+S/Vb6Fsi122Png
	 MVyZa5iuNNy1H06UF+7ti7E2kjjECHUP5LjR15I/nMI/WgIHKQBmJ5o0Q6lLnFMjaJHff
	 H7ezg7G5RMgY7U+ijTBAl7rN6+xnPMrHwWhol6NW5HfGG8jakPeZzSdDcOtAzCZrfa4Dv
	 Z8l16EmnrJtd8ea9ALEpnNKDd95r5Skz3ayxpHdMuaO4wcX0kCUCCw1npaK3GRBAu8Tc+
	 X6dK/Wj4C/ePOqesOxzbT6f4zWNlK+fFc3MzPJSGHqw2999J/bzCJkL6dbv582XKLZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GjXpcLOl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AcT0lH3T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C549C606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C549C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GjXpcLOl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AcT0lH3T
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pQtV3749855
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:59:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TmfQeaOU3+IRWkuLeYVKukwuH5VIzgNvA+xofrd0VxI=; b=GjXpcLOlYJZfkd9O
	n5HAF/S0ugHdAWkmv6DnEpVWsTFScKODnxINIsjAtzVlZmc4LKrfE1NiqqMKlswj
	UdBC1NORNcizXlc/pM0AtRyUYsjEeD5bW6I+z/0KdCT+NJ4JDJpcwbMkbW5tbi8e
	823W5lE5wi1LpNvKPZsdyGrykRuwlDqAvVVK5I90BXrxFam9z4qiD1E3CCtbZxNV
	+GD0NeRHzUo4cqR7lHGXj4I5A3NPpYR00LsQnk5EC5WM0+VESOVaw3VPCwAFhINv
	mD092kr1PZVJ2A/IbGinmQlnhBIdf+fX7D5I7ftB3dvek4j6+V/qLpSwrXrQx3/n
	OUFN5Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh4t3c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:59:22 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbdf41fc50so5178607a91.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 01:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798451962; x=1799056762; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmfQeaOU3+IRWkuLeYVKukwuH5VIzgNvA+xofrd0VxI=;
        b=AcT0lH3TF3XgtILIsvcCmnn5XNUjdlidodpRQAXICWK9t1a6IXH6oaGIug8YjT/n6s
         cwwC/1sQM9kpRZ/erA0Y8mC4i1rMvgkq3P6KhfzaFqLMXBPPU+D3XNwHU4bB320bCfNX
         IZO3bWQL3JZPThnCJD+L5lgbN3AetNiYRBZH1LqXDxBhixwZR5pm/5gFim/i3P83RHdH
         yZlwxOQp5yGWMjcU30SnmDizJSWq9BWf9PR7s7bOWuTjt9LYmPaRyp7ez+JZmyEmYsBL
         cHsiTTqMQ1TVBMDriOnYtQdB5wOUBLWCo/23C1P3o8kR5lMwW9kuwTnvLXXWHyWBnE91
         XaCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451962; x=1799056762;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TmfQeaOU3+IRWkuLeYVKukwuH5VIzgNvA+xofrd0VxI=;
        b=tgW2DFdJP9eKhBduKe5RIBMnGYzm7oehwZH7TC35ukrUyxhPvDCGK0Z5IzmXs9rJHX
         Rz0gdX0xW/t6EGnGu3IDliLxu7Qk0RIsbZ4Va9n3sYPMRcGAhPkhROKa/rMHY/+GUuV4
         yUvUP6w3kGJ70Op6z4CPcIQzUGyAwqmhEptI2uEun5TE3+TWGfUNyXHroHzlo98O4IPl
         IZsgO4+iwSfE+OexJ2jbEL5a0C6o6QT8BeVFATleAxsFmyd7TqhbLpJeK3gsG6dc0yGr
         S0JwjIXAqfre3fvIU2Vj10M1yQbr7BEFioU1lD2w4gsrHZD1xn1TxIg0a+I1XuazXz19
         WaPQ==
X-Forwarded-Encrypted: i=1; AL+hErGaHuN6/HvEfK9hz1XuXQgtvbn4w1NTenvmldyib9BFsrVNyLe56YrK/r2KxvRRlIf5CjdIdZoMh7JW@vger.kernel.org
X-Gm-Message-State: AB4q+uH+CA4scctru6LmC7kkll6dCBo9ZKMc3Hh9VaCPKjMkeEwM0VAd
	J8w5JlWP16CNHJ26yFZuJyjlwcEqkP1DUez4nKXFUM8cahUM9gpGXhT06lozUNDgOhVbdnWlqoO
	um+SpeSJ2GfgiBkgxokr04eDmzR54R6p+yMoFwz89oGeD8TXWomyButjnn1Y6JO0=
X-Gm-Gg: AZFdTZcWbkIkB2AoPaeR3/pOsOMnTd91JXLs2HG9ZUvwM2qP7DMDunKCp12z8vGBO2t
	/m+XGM8Rpexy5zpR2KKZbHQ8Bzu76J7fuypDRP+tXtb9ltPosKI5XHhFDKUZSywvNklbF/U0SdT
	AQ+KuhHKknvuDIHe7A8XTHX6TYGagZLfbBFai4WWiQepxN8TNQKXxfy/dSDxohVMl8dqc6kUyC4
	Ym2oOtYgJZhQf+DA2L5FcOHwg+p5NVMGmzwqearWiHmD6CCyi4JK9VtB+DhEV+U9g9WPiIfBe9s
	FTZT+pbYQaYAKbENFmjgfF+toy2WILRv1xjG2YKNxdsAAKTfovWAxWeD/6tpuXxFfqGei3PBE80
	p3elkM585t2LPeSLncVlz+ftC+iiO+N64gv3HEr12H6+lBE5C4INr0TNTNsiFVjsqKM6BdBTqnT
	uYBSZUDZS/QnEbyg==
X-Received: by 2002:a17:90b:1847:b0:3b9:31dd:333f with SMTP id 98e67ed59e1d1-3bbbb483335mr15661020a91.28.1798451961779;
        Mon, 28 Dec 2026 01:59:21 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3b9:31dd:333f with SMTP id 98e67ed59e1d1-3bbbb483335mr15660993a91.28.1798451961141;
        Mon, 28 Dec 2026 01:59:21 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm23002004a91.4.2026.12.28.01.59.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:59:20 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 15:29:01 +0530
Subject: [PATCH 1/3] dt-bindings: usb: qcom,pmic-typec: document
 wakeup-source property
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
Message-Id: <20261228-add_wakeup_support_pmic_typec-v1-1-620b971aa401@oss.qualcomm.com>
References: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
In-Reply-To: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798451951; l=962;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=hMfNVXybAMa1qsnxUwxhWggQmeZRws2YoF3BiWdj90E=;
 b=5s41VzzvZRve8cQznH92KOc+O0fr4BwA/K2GZV3zep/DWPkGYDS8+1+BeAnDLXINe1Du6S8RD
 noGYvzwgQeJBHBdl0pohfJnsIbYppQPi9oaHrlWnMmD99JAuOEGttfT
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfX5lL7NwRZDhmU
 J0JbQ3n+kZu78xKdR3iFpCD3xmGMMEG9ZEkSFHfaUwYO14DldETKPRlPXEbrS39AhGC1pZAS4hZ
 5e7LtHtl5NPEgyKgL+ANbyu+bTxec+PtdvL0bZUt113czYmkP60lhXeDhQEgy8wK/ha8EjYUv67
 VgVPoyYOBr1LTY6UeCFrzgAXVvpgBJaihC0sQcPdhoC3X7s586s3waH2KTLTe4NzXqLqtry1clN
 Q7X1N0IZjCNfG8ca0RexWE1dhHUm7+egSJ/8kP7IjROq4yS0Pqyc7HbcRRDp9jTEer/qm3ai3VU
 FI+8IBvmBoygf6VPUrewH0JwufG2rl536g2IJQnch0DSGY4FXw9hH1BNBsNz7NLnWVLOQpUDEAj
 gNaEh47DXk08STgJeFpmMgCFFa3qUTPPwKNHP1zegOfLw63wbQHkRwUii3MBZErS1L54s/MW0Zo
 tL/Souc9gt0iHKmC21A==
X-Proofpoint-ORIG-GUID: aDo6hfJWj0oykwaJEe1a4RtByCNM1sy3
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b3232fa cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=hl7zfgSD5tn1yknCas0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfX6XUYrXOO35Rp
 io8chKfG3cMXxiOt2ebDKTw39K3/2yuWy/L0G5gu7e2EPONMyz9tfuB/iLXWgYrgcA0n/Ou8cQi
 flBf+7UhFcgSnmB+onra3ThC6P2AKEQ=
X-Proofpoint-GUID: aDo6hfJWj0oykwaJEe1a4RtByCNM1sy3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280038

Add the wakeup-source boolean property so the Type-C port can be
marked as a wakeup source, allowing VBUS and cable attach/detach
events to wake the system from suspend.

Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml b/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
index 84ab93e70d99..1b16e32555f9 100644
--- a/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
@@ -86,6 +86,11 @@ properties:
   vdd-pdphy-supply:
     description: VDD regulator supply to the PDPHY.
 
+  wakeup-source:
+    description:
+      Type-C port can wake-up the system from suspend on VBUS or cable
+      attach/detach events.
+
 required:
   - compatible
   - reg

-- 
2.34.1

