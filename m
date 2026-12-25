Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216158;
	b=Mjb6Et/WRJtT1c4/28Mncv1KzmCtsQEQxgq2DquWME+T+pQ2XvRv04VO9zN2vKWMiBKP
	 3sfLcEUli1oxDgxNbbaQJomeEHuddUfdGBMdS5XmlxUCyTBXvkgLJpskKGl+Z44oxUEVs
	 HLeMr50Wjf6x13UsrU7zgKi+j4y/am0T2pCi1ssJp5nZczqIXgD+dcDcELFSMubR8iJAP
	 bOLhJjSukLCQw3wJ5rZtokYvlwNSqcfv3uTpZwyEJOYeL6wLkH9eUYy6nPED+0g8SawJ2
	 5BuYsAkCATNdOyWudD9RKfowWmM/lf3dZ2DuBtxwnnr4s/fBxfSFwHChrUe9caN8NmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Qtb1l6slIolH4TI8/B6QZh16f+Eqy+YrbpzMR/lRbeE=;
	b=StJ2lprk0rnotKvdHANX7ZRA/G+gbcl76srzhLoKfv/mf9NFkjWlTBLSPtMleb2t/XQd
	 XRtZVpNZR94Ktgf+xjKNH25s6q0h1MZ7Zhxty6ZaX5zKHBzSUnVDNu9O0xeOXqlKI4jpb
	 H11Wd7YxofhH3t0bubobrGlEYpLhDvVjflo4MpGundqwfZH+0KU7NhvJxtIrKghsQH2To
	 FHHvdzmmZ0qVs6YWVt7708WkxFAr5eeZ5JJBRK9fTZ+ylb3evlOx0yLLL1DVlKbAQ6BtJ
	 KX6//NREI0mHKdBA6htSoJCl4M7S6x6soWb4cU5YJmgF1JwHCZOyXaYGMq0G4ham0wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdchCffJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kud7MTh3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1BA606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A1BA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdchCffJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kud7MTh3
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1KZk1939689
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:29:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qtb1l6slIolH4TI8/B6QZh16f+Eqy+YrbpzMR/lRbeE=; b=JdchCffJV362KjZo
	rBHGuQc84raG85lFUcDWebcwr6rWGTezhcVd0j7Yd4Wg/xCuMJDTZC6umiid/V6n
	R+9CAghoZx69wC49h+DzOkgHgdx+fYfUBv9KHUfw4BtDPx1C6R+TQ7CT/Zn5NVxX
	boXeMdY4fGTTZOVbYvqLir+Z3I11eahtzozdfZQG/G25Un9hBETFFcKOr7ZoEITG
	/9Of5QRDZlM/WZFFC2deI7U9ZDnObYLg5eEnOnaeCjQrKaNpRujeIaw43W/Wg2Ll
	F0DFc6hnmuAbt4RxBEvH3ub4529BAElWqvsYyLJpMdg2xYc8/QX/C7H6ipmBxCxa
	FRYfgw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndkqy2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:29:17 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38acecf9349so4188163eec.0
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 08:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216157; x=1798820957; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qtb1l6slIolH4TI8/B6QZh16f+Eqy+YrbpzMR/lRbeE=;
        b=Kud7MTh39qITGz6N+iZ8X4HE88UFUhf0ChU/lTvspgNXWsegoqWvD+Uwm44snLPrz/
         ay5M9qFCwH34TwvsJkXbYjHxAb1ywSIY+l+m5sKIT4fw4BYV89Dq2kPPPda2YRWz67I5
         g7dp8UkWl8j/7JuHtYz/C0HHxmBBH6f2CJyj2oc7oFAg/kaQ4tLQPFmFSg0kM/qrTCO5
         F7YL9vvsFGrvucQMyOuvY5BpI2xVwgrldEANvYTYHtU2osK9MVQ7e4UnaJEJcYIvbJJH
         o3zrwFNQdzyUd/8GmWxy9JEdF3F1mzuwoREo6uqodPgmOOQLBuScr/r3gZuG++vQlohb
         Z2nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216157; x=1798820957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qtb1l6slIolH4TI8/B6QZh16f+Eqy+YrbpzMR/lRbeE=;
        b=ruRFA6MMqLITF46qL7QV2Y5JOaWiQci0iNxhshdINCm8sgcghEe3CRZm4SaWbQFszC
         vRIZMp/lcCflPFumctV5IgjLHm+Bllmj1lXJ8C44ZF2rlFByk9T70DOx4ni78rEpHgNL
         nvo/pibLBAUtcWFXrrDnTQa2J8NNMrnqZb1jAiSHLifALpFfhYeSq6fECphJ6vCw6UAq
         tT7Ty0us5XEj9LNW0IQjSm4mPtFLE05iB9pNbhBDYYw4wbBn20iaZRcwXlsBwX9S/lEH
         92OKdedYgv37Espx65uDQnfwYIBOiszOaqxIm1qHpPBviNKpU5I/3dCimKMm402ciggr
         0WEw==
X-Forwarded-Encrypted: i=1; AL+hErHK7AupySNOOhqbpWSNXbiBeIewmIzGtpgX4Zd/uUGfrgj1sYLlShgKqBK1FR59ihtqidNFJmvddy1c@vger.kernel.org
X-Gm-Message-State: AB4q+uGwEExdliDOuRn1sUf1JqeyIXKF6fno9fZDIhA+eI2nmtv4qvol
	7jAd2EFCqsW1YWr2LjVleV/B4xwG5bGN6gLs8/urhETwf4Ok+moFsn9WpHQZxUQOXbff/mPD496
	5850Al6FWAkD7s42mEQkGuPeOI6O6xdn1sYVLaNUFx8HSBrxak9MvIwEd2xayXauk
X-Gm-Gg: AZFdTZc7Wvh/siTQemcr7Tww44pvw1CQpegGgbYqug3QxL62NIqb2ugfa2kPkFkEL1x
	OvbeT4K2Lf5BI5vuDBJCM/o9a8Yhm3/EJhYdjUzO5YUkQwBc2aOyR0+13z/MbydjH4w+waisCwa
	B4VVA2ebH4khvp4CZPoS9GEr6OgfqRwF/y8Z9Rxmt6opc0xYHBeTaquFIdtMyAuar/PFeS9VYE6
	LvuMey5riNWY0uXelmN4LTrQ541LCnoz+Is994+zFuHhu04GNPCYtlWFs6P4V8GvWHy7hmReJel
	3kWZYHoyhVzF8OA9t56mYsys7yQ+VonI5F2YIHieLRXkQvfLC1syIUIrWxneKHWiWX83XCFVuHM
	s2Z64Iir7JAb1AYB3TXE4QKasyuvv0T9/ihE7jFy/JmqGqexLMAOOfF0h3v4nCHuSjrlnStwaUx
	dnTCl3ROwEVm6c3Hk=
X-Received: by 2002:a05:701a:cc02:10b0:1b6:2d0a:d745 with SMTP id a92af1059eb24-1c9b94db96bmr12191814c88.30.1798216156815;
        Fri, 25 Dec 2026 08:29:16 -0800 (PST)
X-Received: by 2002:a05:701a:cc02:10b0:1b6:2d0a:d745 with SMTP id a92af1059eb24-1c9b94db96bmr12191781c88.30.1798216156327;
        Fri, 25 Dec 2026 08:29:16 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:29:16 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:47 +0530
Subject: [PATCH v2 11/11] arm64: dts: qcom: sm8750: Add CRM property to
 dispcc node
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-11-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX45h6Xzedvs54
 rd8EcUkIUxPcrLprP9dC9VIR8qwN/iWYDqhbs1l88NYfb2+zV5XvCarXFCx+Y8Fq4NUvhTHY7vg
 9iuQFIYVMHCJBnJKLgRVRHt/TA9c89s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX30/uV1b0xbWI
 T+obM9KbrMj5CumI1p4QUQ0lgQAoQL8zDsA6YRP+V+BTRkmwZsYJr6bqm3wSxPkBiAOtd+W86SN
 J53Dl7+Hg+8vxacZZD88PO1K0kqY8mNZjr43fyxX1WwmTklNMVEr0HHHhv4Xj+dwvuEMIrbyqcS
 2QFhIDF277w9IGCC28agBujmyu7NlKOxC5z6v+CPyuScQo2HNTwcYCTGPwrPSxoVMitBUgrbAUS
 Pe8BOzczbJQJyn2Ok+ZKzF0C7ggYlqaH5BpiLYUsjoqgXgAUdShJlEPBl1BIdkTKiFswiZL9o1u
 6bVuSTpGnd8A+5OZ1WhVJE+2GpjtIo+XVy5ZlTMNRMGpP9+hC1Iy+MkFh2zPi8/Dt75PwsIXos1
 ief1Vehn1v1Mnuiuo1/mQRbE3exkCDSd2HcNJCaXn0L0CBcy1SPG7rwb402FCN06St+5cSO5XTq
 cDxFlg3BZqPHtD8LpAA==
X-Proofpoint-GUID: NiINa7aWsmvg--Y67SqdkKVNG07vyXl8
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2e99dd cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=9O5dLvDr5SPVWTjaGSMA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: NiINa7aWsmvg--Y67SqdkKVNG07vyXl8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

On SM8750, some display MDP clocks are controlled by display CESTA
hardware. Add the required CRM property to the dispcc node so it can
communicate with CESTA through display CRM node and control these clocks
using CESTA.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index a8e94e222f609175a3868a347ca7d7c94e3b4890..7de642fc7109a6ceba7f2957fba0e50d97be11bc 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -3981,6 +3981,8 @@ dispcc: clock-controller@af00000 {
 			power-domains = <&rpmhpd RPMHPD_MMCX>;
 			required-opps = <&rpmhpd_opp_low_svs>;
 
+			qcom,crm = <&disp_crm>;
+
 			#clock-cells = <1>;
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;

-- 
2.56.1

