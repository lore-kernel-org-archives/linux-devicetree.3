Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360709;
	b=CSS21qlJETEsTfrC7LAcABVjy3rgqLUh2Kb8GDeKPHR2vqltCg3Hv8tR8DasWqzCLQ7T
	 vpnhuMEdJHyAwjLI0xJWALLAf7IsEvaA7r7bR0tknywK7xWlTZGv2YwjcVEo2FASGELow
	 8WCR/edqWAPD82w4VVnjUL6VnlC69mCjbjot6Bjq9IlPDuo+1B21MwFExRNFdSwy+mRqG
	 TH0MJLrdqWnHxkiqCYHPUvR8PPL2EnnFOFeUHyDM5c8j4vh80JjANOOIz+1us7Xivuqj+
	 S6YNVxvFG6wmptZsNEh6lY0njEb/WlS3QZ/O6vmT1IcRELAyXktoVBN9v4Yd9pun5XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=;
	b=4bZirWQ+oxbN2la6+BMcuKu98xad8b0cO7Q2rbkU8IqAxhpNz8Ihm3kbSBzjO82Ta1zY
	 141YgPAZvRf+VXwLic4WJfw9wxNCW3dJzKuvmpb98wlbwAfi0HgFX3PHT47apT7/V9fTb
	 KuVNZRye72BF9febB+lZIVtcfTfW8yq2EslZEppTFmyPNywe/pgQd0Py+tDtIYQKNJIi9
	 IiKTsAjKHOiWvFsP4QX74uGcGPf+QwIvLmgXtrYXV0E2DiQQzsQH45WXSRQypLbLLVE1e
	 1MzugdL5hUUx0O9rs11Q82gt3sd09TFqJZZy41jtF/cUYZ6rB5XL1ZXG8zcKHFNnjdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KKqyx13J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="AuM/qK3j";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878FD606A338
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 878FD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KKqyx13J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AuM/qK3j
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxhJt3730820
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:51:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=; b=KKqyx13JQBxiyq3k
	+ni29G/ZMubruJr9HfsILddBON20ZSYzEwAKM7XRFMVYTNBpwESDrGtr5kK9BtTe
	PIo0+4vSRJKUiQ7vWOHu9yNKWLFk0r0C+cksKNbWg+tT6Im6xBoMqCUhsl+2J/6b
	50ZeW1iIC/c7jyLLGMtx5Wmp3S5qLipGR+eqiBKB6MAoC5MXcS6YvbBfVoulgeKh
	6LIVJtlWaX1YRKkll1Unn2QTIy+jmz/RslL4UNIthh33CEqspBFCuBYzJE/WzGBi
	ybmzOiZasz2xiyTH5C916ie41p2tXexMXDUs/tDBAYttZiuS+v/ItxibFWgwDDM5
	c5HwtQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2xbe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:51:48 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d53d0bd3dso15210111cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360708; x=1797965508; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=;
        b=AuM/qK3jEAI1BQVbgO4W+xa1rHzQmQdn3GUGyLvTn6BbKnqJ2yExHCyDoW9/6xx27b
         uD7PLnv6hfdPCiXu9WE4SszpdRkOYfI6dg82JAqtaVcSFpx+CjY9iMHMmtqVSkrA6lO7
         icmeEFknq2qFAU24UBN9HQULsEQ+Y9NVQ+9CgEgwUixFuHg30j0JpIIouQ1YlSWObJFQ
         mlgW+JQBkzpXgZspQ0RIF6bB+0YR/9GTMaP6hxsRJoTNm7vQB+R8KP3xKwtN7hobU1JM
         2MXM3CKMZTXqYzoyr3hgiBR1cLlfDHKX+j2VKltEHPtTsZkZnxrurzPBkPNkkDXnmXDa
         yt+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360708; x=1797965508;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n3TkYX7UxrgFux0jUnbGm84jyZkRVm8xkGO3EMTnQOg=;
        b=yia4lUKq1m69zGFd2tB3DMBNA+sppSzu1Cbp6i4Q1cNUayUtdxYJJF5fU1tjhTG3Rm
         Oa++MZU+XPB6Z9WQln1J8gZxrFdy9/Td43irocuM2gqKSJU/jW9diJhVtXNUToITiFQh
         ZsNZLKth/asvpbBqHodGyQfH6/+UyzCtRuaK45uewmB1/spUigWqhbYVPfNuvLQZ5Q88
         9gTd7KTNsOEeQkbv98mZdoBi84M346G078qAnDAh6Bli+eEzqp3w3Y33K9hF8N1Uw7oI
         XYo9UtXpaWO9baIxrktYXiZPfFqF2gFFiZCu49uuDnHKNOWxByw2LaWZw7SaRNMQxXQe
         67Sw==
X-Forwarded-Encrypted: i=1; AL+hErF+GB7cqU2mVHqey8IIIwNQHxnootfTatIFjQJAQFlPgBqB7n4XrZuw65z+yKgpdqguOgrPLMP8mwvw@vger.kernel.org
X-Gm-Message-State: AB4q+uFrY7Byr2doCqTptPmmfu0wEO/1/bgu+R5jo1wgXXyhNX4RRiOw
	DCuZ3UneTGUmvr0dPFbsxsqXnuBaQ32O9lnlvXwBxx1wyN0Y+XPN7E928yBk/NVaTGyV36F6ZPc
	lM1wCvbsbdf4QtlhYSOwa5bOX+KJX4i64lQ37dG/a0AWp+aJGwEb38Wdr3CqmdiJX
X-Gm-Gg: AZFdTZdX6S+aQWCnXUfttnQmclKMOI2cg/QjgBAbH6QFJC8AsfVCY8gUAzW2sNNTx1a
	A3qTBR7O1p2zSimHC4Xz8kgqOV+F+gI1CVw2549Ox2yxqKyiK+qjbTYmHy28wD7ePAI+5j03CSx
	r3VulD2ogQu5NcN/wUOQ14/e+zSP2/5njmETeJHIMYRKI4emz0gDdFeLCXjqkB1dZ6PcnnBxvAC
	4ZrbQssGnp61cASm9bgHH/7lU9u8feAuKEJe6V8FJokUQRtaqOuKi94DFTOYMKUSrjt0MpmYoUM
	xlbrO1sieqb0fKZ1BUn24tLUbGa7C+2etT2HP8SNyAos8/BHldxl8qHbDde81W2P0yOLTzrj7l/
	SiQN015tBGrGjiom5rKMNXN6fZ1va5k1bvY9Nw+C1GP5kzzL2hg+YMmVWiJ8qnOck68LCk8ptLm
	0Joi98PWnG7VcTlxYu2lOOhQxD5A/9v0G+z7j9aCl/EAw4M3rGCYfei8Hmm9XlLHtTLvTfGfhh
X-Received: by 2002:a05:622a:1921:b0:55d:b673:cf4c with SMTP id d75a77b69052e-5602fff3089mr58702291cf.9.1797360707671;
        Tue, 15 Dec 2026 10:51:47 -0800 (PST)
X-Received: by 2002:a05:622a:1921:b0:55d:b673:cf4c with SMTP id d75a77b69052e-5602fff3089mr58701741cf.9.1797360707089;
        Tue, 15 Dec 2026 10:51:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:38 +0200
Subject: [PATCH v2 1/8] dt-bindings: pinctrl: qcom,tlmm-common: allow
 functions on the HSIC pins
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
Message-Id: <20261215-msm8974-usb-hsic-v2-1-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2007;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=9q8NGWQK6ii0/t9zqZL3aclWNrTWoQOecacK7QQMB1A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw7JYEBF3HzPcWGnXYJfkOjF0ge15tztwoMi
 q5EArQISaWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMOwAKCRCLPIo+Aiko
 1ehTB/43sGn0DyQ5uF4Qh/vU07MAMCq6CKTYUSEGCUAiMtHSCUj5TXDBXVeB81Gf1Z3EuvfX1id
 tdLOlfZJ+ecTu2zX6trHpkgRsPgLix6ypAO3LwaYSlm1cKyK99oe5GaUNBwXM1T0VgndXSLl9an
 02BoqzPTzwC1jFznHUp88tERNfxQG/lQ8UIszq1vg5Zlx0I8sRbvXunj8VxCumy5OeuCeGuocKW
 oUgq6T3bjQw6lmqsGMOETjwnluu6EI+VEirfBtAZIRqjBjJx0rJZ3DaX17nIygN0hX1e/V7nI+M
 qHV5cgM1Iz/umrx8iCz0OjD51teTSUXcfG38cwEtgpYPG96/
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfXze61bdn1davv
 JHtclOSrbQrkLyjd/y9WiUGJX4ZXZfwsfM66QuNTOj1EDee5if7PUSTtkJLMckT346rt5WfREbp
 VKHQMBrDRwgwKccHTnOZtIMhMoWqrWY=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b218c44 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=ajVk9B4GSH7WaVlF-OgA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: iS-IxJxEcgIZEGAqg0D32eGE540gB2O0
X-Proofpoint-GUID: iS-IxJxEcgIZEGAqg0D32eGE540gB2O0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX46EABoyTlDEl
 Yp71HPs1JdGuYTAE1RrAoJzN7wmO+j49qzab7RrKm8Pf6YLtN+6NuItmSRXoEVu/TLAJ0T20ow1
 gKPd+eWZZk4m/KnZWz66AMaU1AqeygP6BeYkJMY9tb2FfnAvPaanqmRhu1zl5DZTt5xrYm0dagl
 YhoChpFHNIOdIOrVPJW+s+L67ysnW6t3dRPYs0slanm4E3ZQ+9lgHl0kDkrz4jCX5vXjSkde7tX
 2mOdTo0WYy3ltZY7mu/mVvO79ncyaYqXfUjsLq1wYcbqesRRdmqbL5BAJyar/lIFeLhyQWyI6G8
 zFakmLNBBhFJiBUEn1qRR5i60q9itWEbVHRhtWWAalp6omBcVYCc6RzpUFoUPjzH7Z5gI0cvRP8
 NyH/icDn0npgsI7obocqKRRoIrdvlv247tjQdc8RqYHqykrfe6v7+1suC0WdSrYo9WbQm9RQNq1
 WszceCgWwQdKK3GXL9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The common TLMM state schema requires the function property for GPIO
pins and forbids it for all special pins. That rule is wrong for the
MSM8974 HSIC pads: unlike the SDC pads, hsic_data and hsic_strobe are
muxable pin groups (between the gpio and hsic_ctl functions, see
HSIC_PINGROUP in pinctrl-msm8x74.c), and the msm8974 schema already
lists hsic_ctl in its function enum. As a result any valid HSIC
pinctrl state fails validation.

Extend the function-required conditional to cover the HSIC pins and add
the now-required function to the msm8974 example.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml | 1 +
 Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml     | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
index a9aff442824c..d9178b265268 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,msm8974-pinctrl.yaml
@@ -161,5 +161,6 @@ examples:
 
         hsic-state {
             pins = "hsic_data", "hsic_strobe";
+            function = "hsic_ctl";
         };
     };
diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
index aec72e8c0621..e10aff02be89 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,tlmm-common.yaml
@@ -95,7 +95,7 @@ $defs:
           properties:
             pins:
               items:
-                pattern: "^gpio"
+                pattern: "^(gpio|hsic)"
         then:
           required:
             - function

-- 
2.47.3

