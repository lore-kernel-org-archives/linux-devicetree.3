Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929492;
	b=HQrxNdcXU+/Ub067ZQE1edMVzs/waacIN3zSnchJY24B8py1IruTt9nBeuiRZhf32Dfg
	 Tv8l1oMcqWevO/FNJuz7G96gN0OQEXq4COIwNJ93Bl4KO3r9dk+bpw6FFcKXZLE2fsRmw
	 tIx+y54b06emxOvYMP2ut6IpA4iVZCSemgYI1pLutrel+vU3yl2icJVEFWfTjTJpULQRA
	 ropoNyinOrnVpH0h9Fov+oBs/SQQhoNCivqFxTDysroAKK4TOUM2WHZE+ExSGtAlZePT+
	 nRh+zjBnyi/+GcMEnvjohZkLBd0nWmqTHQupyYQSZ6vv7UtVyAJfHABYb3XxYSfJ9qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929492;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kwSgIbTfLZWTm/LVGJrmMgleN0ag9MIKaH6PecnGW8k=;
	b=D62zskW7dDdPpLUS8BIsf4JtSxKP9AhV1zOvo5kn/LQ9Tm07mF9NP8Bum5tPbfh/1gXv
	 OFdm5pqx+mAwThR/Cr7X1zYFrbc+g92fNGejpAsdwow1LbQ5ECuCp6QryKs6OwHUZxtZb
	 6Ml1cGXyr0q2+izQnYC745a/F6e10WpWfOrSBB5Ygg//Q5jsJGxD0WsgQbvjDbqNCZEaI
	 6mfGfWts1+ednAn12o4TudI0fSwxAWiEklqPw7wXF9Wtj6pDYZjcTX0FgsyS6Me079TCl
	 vXyum1v1I1d3ZhNA4sBxXc2lt4jC2gPqgkwLs+3kgB/6NJ0VH1X76zxki4LOO6Fqoqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RfsqrVv1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dx7vKCj8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D74606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76D74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RfsqrVv1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dx7vKCj8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5UsQU2516092
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:51:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kwSgIbTfLZWTm/LVGJrmMgleN0ag9MIKaH6PecnGW8k=; b=RfsqrVv1i7I8D8zc
	Lef6tFFG/vGJzAqdWgJekV9bEMF/CVGfQz0EvwvFsllJJ7oPRl4PhqZh5EqdLHY1
	GxyGyC7eP2d3TzjvEUAHpecrGSJpR5VeqqfNAfdJgOcQGxhSjL+CkBBnc+eWdHT6
	PjJcZmTo1RJ5yvrCtqUYa3XgNePGNCHmWtitekTgKKqxp0CMkN6NKRcfDJPdoofx
	FKxtL89JytASgPjvJCBUmHKL5IlESOir+2R+nZkqpclqv2esuEoMfbW53fq23oD0
	C01P0yHBwmX4QuHJ9NIyOiMbkkwHwwc9HJcEKzKUFBn8oyemHXn84MJiwbvxkktM
	89gPRw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj298x2a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:51:30 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2299aeab4so352859b3a.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 00:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797929489; x=1798534289; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kwSgIbTfLZWTm/LVGJrmMgleN0ag9MIKaH6PecnGW8k=;
        b=Dx7vKCj8vDaed0ol5P86izm/NtDRP+RT28If80+tx9js4+7TROI/YcPMDjiP2GaUwo
         e5cjPMqJaO2Ih7xQFDABlTde0VI245YAkYnjuZSzp3rLSFoIWIJOZkCrwDL7gGrTLA/K
         T6DjuLs7Hc1S033tmME4VeVZf7uBZ9lYfnEfu5PH4FjpqeW/ZSdMudFP3DxbvW7CoWmx
         87xMqrX1bIqxVb8AwLkpUGgdTfZ3Id3c2/Jcbpy8ZJL32z+vGPQ0ArRc1psTBSGMVYQ3
         JBm8dN/XyyIWBGS9YV/V04yiMvH5tRWDYtOcfc956qMsePPUeN7nHl+PuZRbWqkxwNSy
         EmxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929489; x=1798534289;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kwSgIbTfLZWTm/LVGJrmMgleN0ag9MIKaH6PecnGW8k=;
        b=HfOmWyIXT/TXHwrL7KOAH/WdLlBRxs477EwKEWsW7TMEYoOTF5m+kR11o0hXdT0HhE
         l9kCD98WEL94mO5ZizKJcnqcWgwHStzwPPmlkrvxb3IjR7QpRWkmavdfCjLBYwxCEjc4
         iJyA7qdW9SqNUbe3BmIHwdCvY98COXlXDTS6qD5w0czTGEc5BcfBuX8AJRIpiHLognGK
         D5qYQywqP79EQq5aoHLldGnRo3cwe9odAGRVKpzgBzK0RuNpGjw//V4oKLwXt1COCz6+
         pMX6JpjInICtBgaYb6FBn5wXFY3WL++YW1AnLM+dvx7R3F9z01sCPcoa65RUfLFUzvtB
         DEtQ==
X-Forwarded-Encrypted: i=1; AL+hErHh6rYsIkUnyA8HZd2bu9XxNjjTVEvvfCFeDAGhKKdLU8fxTSD0eKWYOeYuJeA0CnCL4PJyR+jL94M3@vger.kernel.org
X-Gm-Message-State: AB4q+uE7a9t5JWa4Q0Rm6NSqAdVjMEsFJmQNnc4LblVKL2Vf9omkrzvn
	7Chs4I7k52bXylZe7Wl9KweQyDibl1br2loKNk2dElTKt0XDS0RiEv344KEG1HD1F0zR7nZOsKp
	j+K9aiA76njOxOpeIMgNKvfgjt/XJjXsqDE/lYyDPsVJY8a4u82di+dm8FDmzqx4x9iMyJmgu
X-Gm-Gg: AZFdTZdpOsogA4qkXe98yK8RH2lEUc6Mx8C6qSyIr8dqwAUk0dICNEbH0oxS2FK6sm8
	ZxwpSm5O2fRwypfnlpY/hXlGh/VAwWQtiMcrm/7gbLurRSkD7NtIfvWgdYhxmzeFMYTp4dMf1R5
	9ES7svHcvOJpLhadQqvWbTpZZRSmVP4gVKxkYgFCjkgWSPvEje3n956yxztLzo4Mg1I44HAR0eK
	TVTmCPmW3RRqcDD+M5TO768m2aXQxgQjRnApp5tikw0G5EYnEugHp44IV03q/DBEsgeR5sM0BH1
	pz0Xy/MIL5GETAb5DJiGTfb/KfFBf1YIvAIfSIQpC443od1vSwIHczhPKYAru7sbIei7bb//Hu2
	4V9eSjvpAg3y8y9GEu5e80Lx4K2TjUy5SNoX5zskyhLL+QT3hM+COK2+JSKzp/xyK6MUdJEJnCW
	BG1uLYaZuJbRKEkZHhFrlR9Nl+
X-Received: by 2002:a05:6a00:1789:b0:8f2:3e45:5059 with SMTP id d2e1a72fcca58-8f274d9dd2fmr1261615b3a.30.1797929489546;
        Tue, 22 Dec 2026 00:51:29 -0800 (PST)
X-Received: by 2002:a05:6a00:1789:b0:8f2:3e45:5059 with SMTP id d2e1a72fcca58-8f274d9dd2fmr1261586b3a.30.1797929489020;
        Tue, 22 Dec 2026 00:51:29 -0800 (PST)
Received: from hu-hsreedha-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm7938876b3a.35.2026.12.22.00.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:51:28 -0800 (PST)
From: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:21:17 +0530
Subject: [PATCH 1/3] dt-bindings: phy: qcom,nord-qmp-gen5x16-pcie-phy:
 Document vdda-qref supply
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
Message-Id: <20261222-nord-pcie-vdda-qref-v1-1-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797929479; l=1006;
 i=hariharan.sreedhar@oss.qualcomm.com; s=20261127; h=from:subject:message-id;
 bh=PpaECdifnkL6qQF4nZ/EPsaOGGy8DJn0/IzyA2Mp1r8=;
 b=v7k3lIl01JXUDK2adukALLpQJ3sMIeBZSju7BCijrghEER3mVgbYZpuWMJdp2J1MHuu74ilND
 rprJ30OR4SNAVeUomO8Ek8IDBPoJ0vKOta9QD4VKzWG6GhHpBSxLb/3
X-Developer-Key: i=hariharan.sreedhar@oss.qualcomm.com; a=ed25519;
 pk=IQIpQ+cgN/94LwyXI6ZP0PWPyUZmrnRMQYkbY4j7yhs=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX5fiWj3XGBZ+f
 aTwW1/uRkNf808Ph1+3GHcRRtR2MX6NwP7s3QkXswlk+PWf5v0Pf302Vo2i1uUu3iGLvuVwGwis
 GGvng+4u3A/oTPt0DV+8eFx8DJW8IJ0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX4T2ygG+yG7mJ
 p6oj3Eg8/PmH8CHicv0GktuisijOUNRoCcOh4Qgx4bnWALXx0Pg8qPOhWb/LHAlKe7ZbMfe7wNW
 n6rb2hpwb9qMC+HThhtb8nJk6B449jsrBbyfqqkPLdiPGECJpQXOhNNSVCwbk2Kqa7ZKz6t6WYP
 OInmx7z7o74zjJEAXi4zdB2KEetoxIP/dgXc7diWA7jKpswpBc1tTJHgLl7dtDjWPdMQ05xIZCJ
 Qy4Uwm5Nbse7R7GsongMmphePv42/ovaSOFmiA8TnIhdraRP+I/Gsgt1Nyyphlg+4ZnGJPplQpZ
 2sWU/D3rYlp8Q8e/vNdZ4BzuHvAJCHa2WcEAgJgNs9R+zVD+w/g+w4+qh4O36/J/Agxvs9by3o8
 VPJwFQkgVZG9PT5kzXCABzMVWOUsOmsh3Ybc464nbgdjfUg4QQ5z9lxkqHx8B64aGgCUwwCLF/i
 gJXWqdbVRANtaahKUTA==
X-Proofpoint-ORIG-GUID: fxaHPgvOEki7hvkQlDxo4dKUqr7x-YGx
X-Proofpoint-GUID: fxaHPgvOEki7hvkQlDxo4dKUqr7x-YGx
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2a3a12 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=ZqxqvCpSxqKBiQN5LIQA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220018

The reference clock of the Nord PCIe PHY is routed through the QREF
(refgen) block, which is powered by its own supply, separate from the
per-port PHY and PLL supplies.

Document the vdda-qref-supply property.

Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
---
 .../devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml
index e8a779bcfe83..666f9ee0f4c4 100644
--- a/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml
@@ -100,6 +100,8 @@ properties:
 
   vdda-pll-d-supply: true
 
+  vdda-qref-supply: true
+
   qcom,link-mode:
     description:
       Reference to the TCSR syscon register containing the PCIe link mode

-- 
2.34.1

