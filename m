Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954510;
	b=rfEp1avnGG1NWMwLjgYh5avvTsNvlQLceudWA9nB0Ewosnq2siaZ58B7tSXRaPBE8sjy
	 YuAdANfWPpwc+f2JaHWcDD/LUhcxzIJEMZHW4xMRLlLqHb4d6nogAKYZ6U/0ae0yT35d0
	 tuVzA91eJQIUWzXzE7hKGelSSQKqv8iunvl81xw/L+d3kEjb6zsRix9qz4kiqGc6eGpDB
	 WKtIzJbs/zHqpsyImwIQcO+F4RlWvP0aO6lcvZXVdjCJSasO6dkPv0ZnLexA+P8KNxKqV
	 ZrSbk7LmneX3nk35lgN4yHpIhJFKmnIW+m/PGouHOefFhyoNu+r6riVSV8dF7da3D9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954510;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=X3Pzwv7bPjPKn76rGnLxB1XJ3ehyrQwaJout4WTBemw=;
	b=KFqoCSklQ5zJGkvWsoZ0AjLVjbRXndHTxg4KUWTTd8qzHEL41jV/zjtBOLsxSm1VVgsi
	 YNHZ4asI+m3JFIdsiBzp7/iVRI83rQCl444oz4/Dv9+W6Kxcp7MgKNomQPH8U+z6TtNe9
	 MmBuR2/+46znjsY82C3arrtb90e92ZZnfmiGhXO+jgjbm+TLaLvGNChLcHR+roqT22zyl
	 L1mYn1m4bwsrEwg2Tdffpm0Ojue9UZAZPoZMnfDwRumL3DO9KwxNRIcT3qq++wFBkk+ba
	 gLjbvaXHydO9lXIg5PD07XVF+h0vBq28fmqQzJsDpziRV/bjtuun5ZXBxUN6qJCAaBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bOn2qKDt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uf6g1KL9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C370606A6A3
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C370606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bOn2qKDt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uf6g1KL9
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMF6eK03584796
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:48:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X3Pzwv7bPjPKn76rGnLxB1XJ3ehyrQwaJout4WTBemw=; b=bOn2qKDtvvImqL+i
	2gjPNHO6PsVN0RrqUBspUt4FaQn6MttLMf86uATfJNwQUIDWcObq0Ig8A0/8sg/H
	nJECf/eSv/loqIQj8gaTwTEF0OeJe01vLmpsN1AV3XqmfdkvGpaX5suo/78Nc6p6
	dLmoZLnoc/5LqgiNEzpdHWV+hrQrYilh8HzCHq5yZ0N0Zbtanq1PyAZZg/SqlsHT
	MQ+iB7zzVTO350merVXg2/5FsRpEEmPh+vcOt/7/a834TJhZ4RTr93WKMFrMncVi
	SGOW75644ImutCfybVt3pOWltiFX1xHQRH2Smzx368W9D/rKEQf2UpPSM71Vxdo9
	9EQQzw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb053t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:48:29 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95275a70b81so228773385a.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954508; x=1798559308; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X3Pzwv7bPjPKn76rGnLxB1XJ3ehyrQwaJout4WTBemw=;
        b=Uf6g1KL97HZuqXPKGjX8ytt778eKIOb5LMM1UrpSiM3PhBzV01Bx6MCN8PIcOzzFIK
         ulD0i1+pFQV6FZpYLNVbyBg7j64AwOPV/Rj9qEoV8hsPg3cJ1GXVAr+5or0CHWqxKIPY
         2ZtBCSDpj4niiD/rjykaX2eAgI7UprMvrx4F+HZcnF7nsbMiuJujYCYfBxrcM7LKFWdr
         t6GrKrj2OMP33+XHwHGRqF89cmJttdlOf3SvbNZkwSdJXTq54Pi0Ow6b6DYVaEd4st1P
         MdEJ1tch/sWrRuLjeAbpyAvSmGHKY1Cf4VdGVzaG0xsMbcbsr2TNGBLMPydG7uyfuR4x
         oyFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954508; x=1798559308;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X3Pzwv7bPjPKn76rGnLxB1XJ3ehyrQwaJout4WTBemw=;
        b=iPkhn9wW8er1lPJ2ILPO4v4bwAKmd0ut2MUxv6leJqzkZKStHpOTQ3JnuWSbB8pBtM
         +WN+RU1wPjIhfhM3/uiXNL7S0j4++YftINN8JZwltR+dPtPlKvyKizZ58YW947Q+ifkv
         fGZ+QJNAawOfG0rdkdvJ9kGixHnCrM2pinZ4JM3j3txuae9hmPQUSIpPTYr4tJIBGeCN
         BAkPsrrhLiugoOVlz3cEauZH8WkbaLUzzdZtUwj0/Ilz6AMmCgClJQmyrprk1F4Vq7zF
         88mOA0m6l8HcinjzhJ7L+XBg1WYkE2cZMru61l4OKzb3V2MCgfNl7IOp4nAlhLyl5R2g
         xqBA==
X-Forwarded-Encrypted: i=1; AL+hErHJ3B5+WSQ/xA2euH/UkNvUknD6V2lnMyN81/G8qmVsCjGcFg7lUcJmLGLBpJFIQT7rRvUQVyAiJcPC@vger.kernel.org
X-Gm-Message-State: AB4q+uGNRCIXrcQKvHC5oYHfTWkPfd4Eb4qK1YqAxnChAYDH+asnK/uT
	Ry/97+oXWf8dxKNbPe+uMfYQdIILwIn91CrtpfuIkRWQ8wkBfh2vNxxKVhLwaQBLLBVYXQCfI6B
	kbtWgghyzaRxzL3/WFllbTGv6TsvJqutOVbn8JEaF0VV2mJ2AxejzdWjyS2e1V6ZE
X-Gm-Gg: AZFdTZeUospR2rVgRVMhO2jOz+/OCH50syUTWjLlrR93CorOVPK4L+UnEj8a/VcE3+F
	L/Ndu0Dau8yDFA47t14numJRhIxp2HBHCei1ySSvoJmgn6/a9r+JpIigKgmZlcTIiNbesv6YMic
	8NH06eIAyhM8K54z9j83lBL90mx/IsaBx37lDPk9/218ltpdvnBdsgRSu4qX6h6Mruf8hRQuhQa
	7PeDQ/FYL/EGPCIvlartAY3ihCAQWdYUB9z6aZ+5rzagr10eb8KNvna3AIZPwMZxhYFJU0zMvSq
	5LJAR+SlSYvzxIJ8SjXVnoj6SgAte3dRIiLN0BOvGtVrR9AKAqGRFkuacnUiMbtpeoKswluXEpB
	B7G/QsBzPO8Beb7K2fNlvPNYQCYZbReu6hnLyz/MQE+udSwhXFVCBsCp6J+IqypnDnP/0C3YY67
	zyxgC9eAzzuW9XFALAiobaYcIOrDeMaFHReL4Mg9wEXHUj73/nMMWIRJ2i+ZvWq4YYt/z5LMrZg
	WwFhCBMLQUu4w==
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id af79cd13be357-955a1c827a3mr682216285a.17.1797954508477;
        Tue, 22 Dec 2026 07:48:28 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id af79cd13be357-955a1c827a3mr682209485a.17.1797954508009;
        Tue, 22 Dec 2026 07:48:28 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:27 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:22 +0100
Subject: [PATCH v15 2/8] dt-bindings: media: qcom,qcm2290-camss-ope:
 Document shikra compatible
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
Message-Id: <20261222-camss-isp-ope-v15-2-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
In-Reply-To: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: oyIgbqQWL8u4g6I-TuTrTGSDPIPlJQas
X-Proofpoint-ORIG-GUID: oyIgbqQWL8u4g6I-TuTrTGSDPIPlJQas
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX4c81tAq3hYxN
 WZJQMid+l+asJkZ09KNKrR2RU4UAYcZ8H0W0YtiF7fgYthc8vmK5WyloIv/YE/jXDcTDS9k1vUG
 n5vdNaSW2zlX2Grs6EqrJ0xaPT4t/j0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX/kdRVFBxWflm
 BQxeMHOX+Ys1lW0DVwnK/5XTadE2Xakt/Tbeva2T/tqqsaFtWw/QjQf9jdsJbtQHT0N8W7uYjoP
 myaTprFyaNCNGeg/Qj/I3tEEkycf7vdee2Qy1x3mwmP4cIu8qTAwXOyo3OyrZK1DSPhqtPT8Ryb
 pg0/Iuz1KKz7nXVPyzJe3LNdgVlk7ktahBrNX1jNvMc1c0ird4thTiQ516fniXYHCug0StIM1oC
 eoKUcwNWXr2AEXYHJVHL2xqT1xmKZHgKrsoXyYHAUA+9+2rVlB5P2smIhv3AYssCgOPV36uYTsR
 7svS+nhNhsRXrUYHlnef+XVil/byHH1ViSYO7UCqlmT3UPvixhDxOEJZgfEBj6vxgfx5ow52zwI
 fmBu/wh8PSyspbTeSYg8zzCkct3PcC0ogqjPtuFizdtbhZCcmOimt8L26Et+4J0tgFGkMemmXRC
 +bH8jvcYYpR3yDRihJQ==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2a9bcd cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=yPTVd8cUMD2GasGf7IAA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220046

From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Shikra uses the same Offline Processing Engine hardware as QCM2290,
add qcom,shikra-camss-ope compatible string with qcom,qcm2290-camss-ope
as the fallback.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml b/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml
index 97d37c06b0a5..16ab801c859f 100644
--- a/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml
@@ -19,7 +19,11 @@ description:
 
 properties:
   compatible:
-    const: qcom,qcm2290-camss-ope
+    oneOf:
+      - items:
+          - const: qcom,shikra-camss-ope
+          - const: qcom,qcm2290-camss-ope
+      - const: qcom,qcm2290-camss-ope
 
   reg:
     maxItems: 6

-- 
2.53.0

