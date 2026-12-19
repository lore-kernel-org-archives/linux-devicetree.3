Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655149;
	b=XilVFZhkuKHVR7NBaWzrFVMrCCKT1rIO434yAGdeKBOOLetsbQxItPxjk3uG2ZehLccJ
	 15ENcmFndZrILhxN5Gp+EgynLgqrPrNKhbrS0cMWrg75gWma15wBoFhzxbWCXM/Lb9Omm
	 S2vY+AHN6xPGhi22vEe76cB4lY3fnmNm/1V+CwTD36RatfmhbexFafdwzVO9vWCPmMOgL
	 y2G43WQPTSDgX5DgdntyE/oy0HIuUa/Y1iAGyEXhs73MUFlkl4LMXppNf+trvrWfpzPda
	 IIgdCAJrD008o1XzfZM0L35sYaIvx/M6k/+S05BMNQgpSGNM2nJ6bD8RwLOGDhWJ93A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SP4ioBXMGdtkZAaqtunLGjwt4RVgXRlzcXvauAM0Bmg=;
	b=UKgc7YLBlW6AQvXrHOnMcpoCQFEJPCSWzTWi/n8CLI/YEwgTwZU89cYC4+iiCslCljRC
	 I/vX3euzBNlb1PWbdNoqaP9x8s63weaOLa2TNS2BhM09JcDCQpETiGRYc6VTtlRmE+WHI
	 3TEOeKGQWDy/L8qS7SBn2a1e3BnAn+kYMQya6scf4ZwwJxhaD/sILvkUwecewKkmaZwX+
	 Cv+pd2h5qfNiEWqjummwTrS2oO9k0PB83lzQnVeEON5aBT4ddRnffLMZusqhKMUSEobEr
	 9UD+RGb1JldXZHd6h+/CiiBSXq55uzHV4vJUrxnjj/S/AVveXhuZXanz4Xq3gA5XQ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GVK+jFR0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ivCbBlX6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549FB606A331
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 549FB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GVK+jFR0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ivCbBlX6
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3PhrB1377351
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:39:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SP4ioBXMGdtkZAaqtunLGjwt4RVgXRlzcXvauAM0Bmg=; b=GVK+jFR0XRHLuS0E
	uJPYXDH9gmXpn6un96mHukoY+76des823oDTPCHEwktssUeSsLhFkzlIwAV6GGDk
	snMQsL9CGbA6n3R1V0jF8N4v4U+DbSAsnMVY/fJAYv6ZWeNdC0yGNxSJNsGTTVbb
	RdElMQbtS4lPRfSr3zmvees41atDgj0hlVXdmx48konPsEaSD6jp4a0FmpzN8eYa
	d7KXnZiyDZaG139CJyCO9vssKc+5JUIRjTo5aAXihC9jo2arOk6jtRbnighez9pz
	tAoeA4v4XoeWUSsBPAYM3I4vsGQiyGdvJs6OuZl0lxUPqlHtvBAvwrQ30pUZ/3UZ
	Iesvjw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0ug48u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:39:08 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso3306521eec.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655147; x=1798259947; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SP4ioBXMGdtkZAaqtunLGjwt4RVgXRlzcXvauAM0Bmg=;
        b=ivCbBlX65aLyZvXxlIeUSlEdlbdtVTZ8yFsUdNBrS23RtX2MGfShthpWjfZlII3Uu+
         Ugl+NFf/oKIWiYjKJX1JiWDi1yKkkM1R/Im0LZnWH5ckjTkjY+XFZnipZXQvAYxQUpXR
         VDTesS4AQHLz0coMKShLUBZrkiZ9GDw5OmBGrh/bvMSk7i6hAofn+fWpmX4KVH1e9Kz1
         NArOe4TqnhmmB0uQTrkw6YmBUP6l837VoAp/W1AkBkbgguaQsRj+OUyXPV1t3Bi1q13U
         XvF0y04zm0nKgSSLZMHDvNI4BQde0WuuCDBAJq0MEwbQWDEHcXMpo4rE+tAXzBlvoiRW
         eVPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655147; x=1798259947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SP4ioBXMGdtkZAaqtunLGjwt4RVgXRlzcXvauAM0Bmg=;
        b=zWASDUNMxLDd39y6hKeFm3a0psShizvwWo8MZY5w/cuUvlKViRABdgxaMqgKyieNoX
         54AjSNmUQmJnRqIsrqQj6wsKVPT+C1Fm7vwdGckyU+7JUV5pIpdH2KrghD+Y8g2/lkxA
         7Zjrz6j2MF2K0v3GfOEWYKXY3Lq5w5CWtDxp/Kiou6ri9t0/KgWRIrN1cw8SJ7qM8mqP
         3QB3d08MNpX7AbFGqP9QVgN5LoN9uGobx5NKyzlecV0KlXK75CHw5281njzoNjny7pSl
         rk7+Y7cGOUGuRJI3CfV9YgBlfaRrxyN6zraBLEsJkjcAMzCcFnDmBpnJmwHf8I0aLv2m
         ndXA==
X-Forwarded-Encrypted: i=1; AL+hErHPY+FRgovlZ+ugU/QhWygv05IATtbphOO/9WmDfjoGSsSYxHxt7LDQJDPo+ialEOm6ZjRN6DKNWrkn@vger.kernel.org
X-Gm-Message-State: AB4q+uFYiA6lyO4WNPmmR5K5tsDt1UGJCKbLTk1FC+qM9KH4PVS6Ezx7
	X+VOjxwOFI9o9AsAYe4tbEFPvB/zjozupQMiN6XZG7TrdntTk5k6kpxbFdmPT89JGm1bpF9JcVn
	6hHe+4aog0z5j9TcxfgRHwQ4Rhh1Yv2DEASZQZ82VqmpOS1Iz0mPkgXwpcbvDp0nL
X-Gm-Gg: AZFdTZcyqG3FY//KlW2ArMU98rfldbC85hPflDWa6Y+XMbDDNt1MfRgkyeAK05extMt
	2sSboqVZ7Y9ReF4TWoNgAEG2OIw7Jwffp3Ic9zbScrqhrYM6lE5VzLSIRO4UvVYn6DFNrme8MVu
	ZFqp++On0KWttG52TFen8cxjTPz7iqjc1nbBQbv0TiF2f4oFJKeB5M9N1sIdb/LybrUtrS2ABTN
	Wi7mHxUeJDtdqOk2YCqsG2H8XgoUnRhCfw15f6wLoqHyDKmq09ADF092zDbIUTx5Dq84YiQdvS0
	utsQwP30MClEvOaxv0crGAH5Qyskydol97YbBa9yLix/0ZE89Fyi55Y1EaexHB2OdlGFbZSWQiY
	Kg8aBMcACXAXm536PYcw4MGgbZ+cwAGi1lJV2WQgTMm8fNlvJJXB35g8G+0E1CtS/ixWo2ISZKA
	ZfmALBEJGtwx/mV3iTYS48wyY1qUg8PGhDTdZxcG7fMCR5dSZOe3fIR0qphJ1RmR6stsLtMKTCF
	pt2tR8IRrMgtrm1
X-Received: by 2002:a05:7300:cb85:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a9a3af162mr990852eec.23.1797655147269;
        Fri, 18 Dec 2026 20:39:07 -0800 (PST)
X-Received: by 2002:a05:7300:cb85:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a9a3af162mr990818eec.23.1797655146739;
        Fri, 18 Dec 2026 20:39:06 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.39.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:39:06 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:19 +0530
Subject: [PATCH v10 09/12] arm64: dts: qcom: ipq5210: Enable the PWM block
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
Message-Id: <20261219-08-dts-v10-9-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfXw2Xwg/TV6GeS
 ejVNOWYE3nNcrfgBYmQn4wKwkjP7zsdKjQIB4Lt5aytayuaylsUp3Bn0rat+J86tvFj/jqDtbBO
 f1TMMdlA3gfL/Jgs1UXlFPbzf/NNiZ3i5l/kiaHVTK7zIrFnrsyY4cuaz+eMWDNocAeJWQEOzob
 zhuh5bIXYoMh1LIG3ek9waNkHoQcxvoeFdHO2DlHxbr7aGJaaCNKUq/LGqUtqyURXXo3uGPq6cX
 lMGJlwiptpf8juyZC9vCcYd8M8filCQKuhDWvY3huyu99YzxF/O3CNFYzg5QgJNEcGet2PXxuuM
 3O2Bbouv/c6RXyNHcXCRRSHhCJeFqgAI5hHlmqqvZ/mCHukEQwndp+5lK5FPYRwq/PuihHVuKas
 1RIZSX4oxu89H91K1ob6UYeEVjOMMkHNNSS2Cx7NuFUHavbXtZ8PODD+Hu+9lojU8GAwPm99wkQ
 7KIuJg96VIwssQKmqvA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfXzXHCuAScARpE
 2PSsXaRjOFNfaAfqzsPmw5NCusRDw/kzf8xZ/0R4srBxehAg5Zg+Q9KTXo8SGUP9r5qXaIWZWaU
 COy3tCdGhp5cAKBsJwl3Ss+oy8sqRDY=
X-Proofpoint-ORIG-GUID: YiO5wceEnkow2spePSZX6awUUyIMDcSq
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b260a6c cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Z1SsOzVGKYioKmY9djYA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: YiO5wceEnkow2spePSZX6awUUyIMDcSq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190018

Describe and enable the PWM block on IPQ5210.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi |  7 +++++++
 arch/arm64/boot/dts/qcom/ipq5210.dtsi               | 16 ++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
index 72db2886b3fa..3d2bf6eda158 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
@@ -95,6 +95,13 @@ &pcie1_port0 {
 	reset-gpios = <&tlmm 29 GPIO_ACTIVE_LOW>;
 };
 
+&pwm {
+	pinctrl-0 = <&pwm_default_state>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
 &qpic_nand {
 	pinctrl-0 = <&qpic_snand_default_state>;
 	pinctrl-names = "default";
diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 2be33ffc93d9..5fb63d543d7a 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -396,6 +396,13 @@ tlmm: pinctrl@1000000 {
 			gpio-ranges = <&tlmm 0 0 54>;
 			interrupt-controller;
 			#interrupt-cells = <2>;
+
+			pwm_default_state: pwm-default-state {
+				pins = "gpio11";
+				function = "pwm0";
+				drive-strength = <6>;
+				bias-pull-down;
+			};
 		};
 
 		gcc: clock-controller@1800000 {
@@ -423,6 +430,15 @@ tcsr: syscon@1937000 {
 			reg = <0x0 0x01937000 0x0 0x2b000>;
 		};
 
+		pwm: pwm@1941010 {
+			compatible = "qcom,ipq5210-pwm", "qcom,ipq6018-pwm";
+			reg = <0x0 0x01941010 0x0 0x20>;
+			clocks = <&gcc GCC_ADSS_PWM_CLK>;
+			assigned-clocks = <&gcc GCC_ADSS_PWM_CLK>;
+			assigned-clock-rates = <100000000>;
+			#pwm-cells = <3>;
+		};
+
 		qupv3: geniqup@1ac0000 {
 			compatible = "qcom,geni-se-qup";
 			reg = <0x0 0x01ac0000 0x0 0x2000>;

-- 
2.34.1

