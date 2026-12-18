Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589790;
	b=a8ZJWLYJAu3RKzT0j6JGj1MHyE07FYsYULoSdayPBp916zA0OJbyeYJ9brmAN0C4HFbA
	 iA3p9xZr26Cee+9WhCAvFkYLRi2KhmOaZV7LpjOzmFNGQ/sLVSfBmbjxalDiz/BqvLkxy
	 +K+4j9N4OZ1IrBXeVIGKCPTz3eRLZ4wlAPPcEW2g4SVXguXf4HVLWs2xsEbmsywst4ZYL
	 Sh7DKbj3jRNMELGo+rEl1JW2tKXYHpXUprKGCEF6PXndaOmCvCg8x3DFDpE12ASEzuCMi
	 8ZqUzwq0wCRn+G6ZfrlL8oglKPn8IS+0jyttosr/bj5IYzhwdvnDT3ohgcttvVBUPZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6GEMyb0H6oEObIFEn6zSc1DrwkBMjq1R0vXnWExgq9I=;
	b=2vrEUhGZFLYlFUik1sWj56iYSlJDYPBIngp/AwLAQ8hX+qkFn5xlsaUuSVO+/MbHQWOL
	 aSc0/QjyMSJvUyybNoJggoKF6vnYozAcx9jgoioqpvLGn36gWBVU4ebDJ19F9bO2TkUmJ
	 sMoeTjFYhKmHMr7rm15i3VtAWbVzkKDVjuDH9NyljI6ga2coqoYV87oKPnlqOEIBu/3vx
	 03fukpxDBRtYOd65Z4NpRIvpC7LrRDccsqojuGt3uq+UxDqJTeu7Sk5nVuNhII5XLtVfk
	 158jZEUvavgJJ4RTToMXyWTG43bCxj5swW/iB40jIFW0fAF373UvgRkBkk9vyx5INOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JPU6obMp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hGS7Rl7t;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF0B606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF0B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JPU6obMp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hGS7Rl7t
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIA4m843006437
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:29:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6GEMyb0H6oEObIFEn6zSc1DrwkBMjq1R0vXnWExgq9I=; b=JPU6obMpwuN6Yigb
	J+B1Gu0o+/UyMKUT64zGc9yZIk6n81hnkb7DSYiPLDzHF2ZRGWCq8eJlA4tq0Mi2
	nso2+nh76P3UEUSCyeDCfv9WqDWKlKrL/Q0wkpfF1IAORUmgSjfDmUT28vPBRptS
	/tnPW0vT0c2czb5jzcjbbaFb/XMTrFtC1ieCtqZUYCQBb2AiZmoOTqfRmwRN4Amn
	KAtqVjh1FLPBerJynL3oflrhNa3K5fJmLjAgYBdop2sqji9x6lLJDWiVvYBSxnoV
	IW7IAvF4Axhrm7v8ynEK94GNP4YBSrt3WWguJ1s0SvTBLwTL5KPnMYhuosemjaf9
	uHRHcA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryg35y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:29:48 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37beso446417085a.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589788; x=1798194588; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6GEMyb0H6oEObIFEn6zSc1DrwkBMjq1R0vXnWExgq9I=;
        b=hGS7Rl7tbmpLYXAiuXrPZkOhEru+G4vY0NpOpe7r64SQyUJ7lwMtEoGEA7/Sd4+IL/
         YNNg23mn2XCjB86BqFUFGFI4qyqYnj7jZNGiJ4vFbHPgr3ww0uyZLGUBiNS8BbcPQ40r
         yNTVeVfXwz6MfQtXhGhU/WeOtgbxcfC+xB+6oDgue+iK/t3+Ur29ijBHHw5wCnLkfmxu
         k3tOXEIy7eCISAQp4OTv7zBS9jzFU3Ai/Oa3QmDUzFXD7YeyqBTIrfJ4RnY5l/Nde1yC
         4HaNGZWZos8+3ox4VjWcTiBAm7ZsSMb+FQ/ly2nO5hAeNFVmuX9yS4zUG0V+Z0Mz+O8F
         Jf9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589788; x=1798194588;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6GEMyb0H6oEObIFEn6zSc1DrwkBMjq1R0vXnWExgq9I=;
        b=VTud4CWoZk4iZs/JzTrlWxKKe2NUepAGJQDzbnIy2xg2r4+H7Kr34FPFiuW8gb0BOP
         j1DVYNLjaIL21ouUrlXabZkbdzTExvQm+dhHlU0gcEy6RRbGUCXuVuWZpA/mYOctHftD
         AIULSKRcqb4EuPTIDoqkEEr8t89i8aFAEEMZwc2BIsjPvGkhw5gqvogupYbITdFFsB3s
         MGm0ToRoTSnMzVH7hieOkZgwm00MJxKT8yjJzyPMtm4efPZqvTRcnYcST7frPhkNe7dQ
         8faKXKpwdHG2JmIKsh2mX93e2+lZDEdun2cfaL1oK/wavWQuzJX8iXYoWd7e1z8O7ph/
         r+rw==
X-Forwarded-Encrypted: i=1; AL+hErEfsPq+HeRMNjJGKohzCidjJOtZ3/AUA2L+eZTdKlAlqHTq2d/hzRR+GeuxC21L6jRWWXMMG6OLv0oG@vger.kernel.org
X-Gm-Message-State: AB4q+uH9GULixJpiEyLcWC9cnhG42dsxSQVaUcLsyt1xRmgOCW7idb9u
	fIlk+INTjjqPgGTWpT0kIy789Yhg2746k60S2Ie3qYOss7bEjhfzAut+DMdsax56x/XoQ9Y4/cj
	bqZJpkoKJM6HjBZQIRE5OnCpQxXHkx9keRKy18p7lMXMB6yE8N6sO7Gz9XcR/qraD
X-Gm-Gg: AZFdTZcLGyH6uvCGxSSQcPs+QqB5O1iAvTHoFOUg4Oy3131lPMzWD5L+OD2VCx/oAob
	DacxtfmKMeKBKkTQeVZKQrWvtnfhKAKbDDzioL/NJCMAszL1k5OGAGPYeHfIFC+b9RoWQgH1Mrc
	KKF2bnwpknWpfvE4oZFUFfu7Fumas5WKkYKUK2JUnMH2tyeBYRCDPbL0cRfnYd7KUkPUc5Djv/c
	9NrmUMpw1blvgTtC/bH2ld4c5k+vTOJnYHL8P8GwT5x92GRBGy1NTU+uu6dSbhmKARtK93hYD5h
	q0WPpJTdWSPpipyRRZlaWxDHpfs7/Qk5VVuFz2wxpS9X+JYK6+3S8v0NSAdskRgFkIEw6RkU2xG
	n0n56bB8sFqdcQSYDWOb0NEKzO4fVu5r6Bj6uologOD1zqdolpcf2s2zOa1ahRgA9eJuZG+IKef
	8tm22kV/OXOcMzaJt16JTvdMXKsPvQsG96eW99j+Wmf6WkGTsRNq2zFo4hp7SFV6RMj4qDwtMOC
	Q==
X-Received: by 2002:a05:620a:1720:b0:93e:f9ba:6902 with SMTP id af79cd13be357-9504b60b62amr365176685a.9.1797589788047;
        Fri, 18 Dec 2026 02:29:48 -0800 (PST)
X-Received: by 2002:a05:620a:1720:b0:93e:f9ba:6902 with SMTP id af79cd13be357-9504b60b62amr365172785a.9.1797589787547;
        Fri, 18 Dec 2026 02:29:47 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm20585215e9.2.2026.12.18.02.29.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:29:46 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:29:37 +0100
Subject: [PATCH v2 3/3] dt-bindings: mfd: qcom,tcsr: document the Seca TCSR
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
Message-Id: <20261218-seca-tcsrcc-fix-name-v2-3-b2c23a755b4d@oss.qualcomm.com>
References: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
In-Reply-To: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>, Lee Jones <lee@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=908;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=SO4vPC4iAOEalNB9juFzWDiYfoyKbZHu9okxo7RG1DQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQsStPItTQvMwdodt/QT6jAzaIowpBQJEAhCw
 72XcdhbXeCJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayULEgAKCRAFnS7L/zaE
 wxH6EACrFCxGTDQUWVi+fvIJqgIskLX54S/iwR3NDfP5qlSNuBRivKI45pDesLwGwsL+nEH/RX4
 15078TZsVWUiAKfVU00S+DuWtafhJcUrpaSQEj4cvzbhM0jO0XaFluSDq6W83whgzLIbI252ugR
 ProKal0nmC8gd8YSt3k8517h6eHx9YCjV6AaqvIR2fGM6KRoJUh1bxcElenXN7BhSwiPSQXx8OU
 /M9tgI82AJfw3iinlqfCV74WOPZ8YPwcKsrBkhD3Fte527JpA2S1VDuCJcw6mJWj5Col/PekrRJ
 h3VGQ/U5XTBBXcX8yDMZcaRCg8xxxhI2SFcwPfRHov0FWj6oC2IXWZ8/t973DkzP7Ml9KKTZIJR
 0pl+aKJ2H5yaW5+guvkCp0XAU3gGyTKp+CVpVJKJ50b6zr+vt+3TVTb4JWEPFP3GDffot9ozWpF
 U93lT/JPQ7+aWsDOV0vp6ERyxnRU/Vj8GoiTKXQjNYFCV6q56DMjiMLXkm2WxxtGKSohfgZHc5h
 oL+M1xjTGwfsDhPrAvSnYc9tno1tDeljqiPeOc0+4A3m7v0s/6pV/4k3dFMOQv/NW6hPDODAL2u
 NG4RM6J/xtuBh36Z5t5pNphN53+vg4k0SQkLAmWL6rQYIMQBUU2yt2QF+89vF9c4wgbGrCdbChK
 KdLhGEm2R9FEj+g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: 05-CpUYELbp2COhzoBR-eo2hsrnJmltr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX5o0VV7ubBv+S
 GbUsv3/sjzM2gMRLVPP1KiqAbzLXoX0Ze9TJQg/T9FLvjcyYBTMoFNsBFfbmX5g8wEKKZ8uO/es
 BKAVcfk8xJEuqg5+c8TpyK8vwCdLYEf/AaSJz4DFMBrPv3+RFyQgyP0Tg8hljW884PLsP3C55ZR
 MNYQn+KvRvrUmnIpvK9e3Cdyv+dfg/2nSsiXuQEVPW6WU9OGRIC+4nHH1zFLTLRN78tYQHHFg6u
 +9ULJl7DNb+4TnVYlWwLjnxXudH+ryau8TKqtZ2i3Rb0t3XF34W4DPOXWi5SiO4bhwulvMyqZQ4
 JOTP/8N+RSXJP4T+TYH9GQZbDdOPayTez4PezOH1tT7Y1HV+EkIRg9mA/hnDQ8PUgyPO9/AHUY/
 Kr4jGZQRZ8e9vMzVYi7+avWYfdAjhm0UFFGYlWow2GL+HWEcBj97moLFcCw4r0NJecsnqSUXvFi
 rkx28PVnMmZV5D7XHiQ==
X-Proofpoint-ORIG-GUID: 05-CpUYELbp2COhzoBR-eo2hsrnJmltr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX0mvzWWJ1UVGf
 WVQjnSXBYU8rThkgichhniy1IqMQhEItUTAdYZQ1v/AiY2kQBv+gXT7eN9fnxfIFYxA0dOg29wf
 Isv+hKzvrFUAjGMjjllstu5RZeMrai8=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b250b1c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=qbvXIeDiz7mJ_XkFemkA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180041

Document the TCSR register block on the Qualcomm Seca SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml b/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
index e8a681b5e6ad735e67dae93cb6678730f9ac621e..9bcbeb7a932060166bb48804cfcdb06d634104e5 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
@@ -37,6 +37,7 @@ properties:
           - qcom,sdx55-tcsr
           - qcom,sdx65-tcsr
           - qcom,sdx75-tcsr
+          - qcom,seca-tcsr
           - qcom,shikra-tcsr
           - qcom,sm4450-tcsr
           - qcom,sm6115-tcsr

-- 
2.47.3

