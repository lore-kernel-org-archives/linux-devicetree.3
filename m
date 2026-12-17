Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514558;
	b=dx5Sv3jfjZiEkZr6lJ5pi7ToujOl0gleUkMsej2nMJs7IZB8pH81Cw5t0Apo9a1g6Zhg
	 k71uRn3c+xG6DQkQd5BxBunJPgiyFZiaNX3LQdunSOZX6Vc/4Y8hZ6Vs/9VNpqZwY/95Y
	 Gp9nxo0Z640zL16AMHDuWOvecB02GdnuoyfSDDHK/gPX9m16v4HY/PxtJr+lfJe+7WGEk
	 thiQom7FLuJlzanz6HiVza7ufnEod2MXuVG+HFkt6NzK0BX2SuoufWX+7Volm94u/+X37
	 cJ5f8hcOW3M7BjYOWxFM9EBnL/KwBd2E0tA5PE6qHHnIMxIBB3xDJ36iLXJBiudeWnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RVC//F/HI2YU9Jk2eXEtZaZEhqql+cY+oWd6rKBX9hw=;
	b=BlZmsthAtyi3atdg/A1JchOGN135tOJJ+E4y8boiwlAcDBRXcAHngOhgym5uxK17Y17v
	 eni5eJXTxR0s4Yvzpe5dwmCWB2Xx9ONIX1GjjQfUJhDMOMEWEPIq+Cn0ewSrxp/6CLLvp
	 vznN7I+OVTdrzSQlqm+SOtwXO/d+3bjFOP+QNkHLnfaS9uJ/UKyh2sjJSfW4IRljkOcdi
	 ZUpfd3Wpv8GeO3D+hIVdswhpfwb6jb1hXbjFOII7PCy44HRxM8hL8jzv1F1rx+z7k8eAL
	 rRaUK8rehzLmVfdD7OfJLXTPJCCI6IWgtZ4qLh9gLEysvuvivgPKxVnIb1pLQyM+qdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mw+vRTMI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K84kxwqB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3F2606A32F
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF3F2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mw+vRTMI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K84kxwqB
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQf7C4090646
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:35:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RVC//F/HI2YU9Jk2eXEtZaZEhqql+cY+oWd6rKBX9hw=; b=Mw+vRTMITa/ta1ng
	eUxOyt4hqrXF6beJFXA3FVRXupu5kQAcJDNJyMYFhlT+TsCyIOHXHMY7YpPGP+Ht
	BlQMooyxqCKzzKN/PrnyHqhfIAtTCl6xKnb7Lmqp71s5GB0NNLRv7ws+ftGok8et
	lu4sFz1Sco48IlMF/BO88XoCYchhuS27QpgnYufYkcJX1uVEtK98gLwPijAzarID
	upTkDTQ5CcoLoadCyIcmZYrjhxyGQVxLklGnj/Ye64TfMxzk22heu4NMnqtLxDhf
	mX1unT0vM/xm1yCclCLp7Pjk7bQFS8b1d0P99NpmHpc4aFrGA1MBCPpz2AGp1ErE
	LfaWbA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8u6y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:35:56 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93cb7f9bb86so146903685a.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514556; x=1798119356; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RVC//F/HI2YU9Jk2eXEtZaZEhqql+cY+oWd6rKBX9hw=;
        b=K84kxwqBoWYcR8B29sN2aSlkcgOLk+iZGKmk8pbqj8tCXKYpxFCJm6OCAAYuxa+QvS
         2HcI7nfP4JsgpCo5nBjVUV1r5lPN2iy/erarxUQJUswu7u1b8DRXZofAWem27gye5bOB
         Vf0nI06OyTMN+sarnoSd/pwNpHrceWOVR4O8CZZTdAHjIggIhcW0SVo5vCKh88FBRSeL
         9GZYKeaAZ9FeaMcEIcWUaZH1OrSwgSjfBZe3ksxdsQqCvRolQp3K5Ci+2din4XfRCMCC
         SXag6jEfQrGCjm8BPM4TiNHe/rGN5VU9138bQ7vC11VJxAuIC+Gi4WifgquMISVmS/sR
         bjjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514556; x=1798119356;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVC//F/HI2YU9Jk2eXEtZaZEhqql+cY+oWd6rKBX9hw=;
        b=C4vXeWluKLT9i+4RhOztrfZseOXz5DoZKLTO+JnsdpH79wYQI6Anulg3vp1+94t6SL
         F+ymxtXT7H/5p5IHN5BY1zEX4c6kI1KDyF8MyUvrC+5/19Xmoo/inVT8uzV9bxQ3HBPe
         CRpu3uuiNdH4Ezeeq4ilnrVqYzIX18dcn5DaczfO4An06d8AycO38cSTRib92GDO1gRv
         +S0tDtNbfu75u/MuNu7JsTxEZTejP7zXbVKvDx0ywpDicBYMGWXNAgTTYW2jCveO8oA+
         CwEfLRVyFdRHjbGwxi23LAB8iIa+66uojk2yH0C4PsLvwqJZHhmZzSKRqq2ZkDtctLQo
         1PBQ==
X-Forwarded-Encrypted: i=1; AL+hErF5maOKqBhm5KhRj3qs8tGqjRrvPVIruM/foglqGI2uochePu5afcNKU+1+OqeeIClPCCG4qLahLKb4@vger.kernel.org
X-Gm-Message-State: AB4q+uHLP6rIcanY4r13+46j5YzLmJ0udtEZaJGzvN3i21dxHiqW6dqp
	rPz18Lwp5c8sJ/qmeuTRDmSH0jLZRLNs+i3ELgegonMKssjQLqr4jtQ7e4eKAqAnI9Xh4DjZUi2
	L8Gpa2oBm7bCV68scwcpDrHCyujBPaZ2gUCEcR7Zo/wEM5iWm3ca9evZsyhA+d/Qm
X-Gm-Gg: AZFdTZdzS6N5oRb229YKjBf9cSrBYlMOiGgAuDI24ZwULP5iQTCYr4OSjeQ4tOutmIm
	XsvLZSzwAN8flkLiAK4iiyreVRQXH/N2TM8FpY52qJiQ2YPhssuRf56gLmWl6zK9mHwl4ko3slH
	hHrQZ0sL9PDuv/2d+xKdMuLSE+ObMSHQe4xXSDgNIZKo3K2fLQwEX1X2s4GmUfYVSpDbWHZKLIQ
	j/DRXlbM3GxFxUogyVkzyXV2D5ANvgzxBOhJNr5Y1tSgRORAaArAHq/dtPqreR9HNXNSrWhO2+6
	30+XUGba4qaxtdOA1fuCGgki+cKgA9sspM6J2iajefgx42zq/V1VFYSZoYGXH+ZBtWjL/ZJObqw
	G67frbActOplc8jO1TH2/lImV8GzGPznbWRr5N2Q9nVaLyT1B5f/2Dp5Q+7Rj2Bz+VCRciixdHj
	FT4wbZwbuiVLwyDI4xUz3a8Qj2iflzvhUkzDfdRKPv9C+/vqbP5MgnJCfBTuqYmgg4MpgAbd6w
X-Received: by 2002:a05:620a:1b9b:b0:93f:735:6c83 with SMTP id af79cd13be357-94f120f3f50mr277448785a.56.1797514556076;
        Thu, 17 Dec 2026 05:35:56 -0800 (PST)
X-Received: by 2002:a05:620a:1b9b:b0:93f:735:6c83 with SMTP id af79cd13be357-94f120f3f50mr277442885a.56.1797514555549;
        Thu, 17 Dec 2026 05:35:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:54 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:25 +0200
Subject: [PATCH 4/7] dt-bindings: clock: qcom,mmcc: allow the CX power
 domain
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
Message-Id: <20261217-fix-8996-venus-v1-4-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1072;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=UmnBjm65RYAyRksCaBj8R59WZnBtM1tFQaQrAE7GlBY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+Uvy/xnb8vjTyaYcbBbJ3ENsDg3kbArPhcLZ
 0bI66QVXK6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlLwAKCRCLPIo+Aiko
 1XquB/4jg4U2QaUmOieFGqoTKa8mh8owJHbReTLwQHWb6SWvkLQ5GkkBs6eeT1pZgXHcqqU02pY
 q9wI+JvlBCUkaf4z1hoeoaLA4s9KPkWfYurh/8pdYWRNBAYfLlTaEYUnpZg2pwMo//7cPZVDYRh
 ms6+RBG71GrzFiw+SajLmv8FVzzgLcgImxXpr7BT2N8IhlcyDftnnATH0l7mgkeOyjYZ6XgdxfQ
 2UBHnHE6zNZs7kl0/VXIUeEToOgdPKsm9V0WEnaYwXXrpjfqiUbPyDd639nVOPzI29wqfCGFcj8
 7aMK8K2ZtocHM5Dxoee5LevjudkilPfnKeTwBf9mjd+53jhP
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23e53c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=N-hMMUalJ19u-V0iceUA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: MzPSuhZz0NL2_AXJHlhtZLXz-uq-8Djs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX6IoznX3ZDhQv
 Sdt7cJqxs/Tq74UZuWSlMbXRQH5szr97xyHYxAbLfA4daHV33NozWeX9+UcoCm/UKZ4kkE5Vmkv
 WBm/BTG4vjUJHErnx1/Y/3qhGUfTDqg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX2VxCkKVTHn1D
 Dwc/C1sIp+B4kUJTlC00hZ5BrBGfvNSIChJxzXkGpwG9n+yltO8OIs7ZlzHjRa79yutiHbfijg0
 MHfN4lHONIXvDpDDsR0ukvTuuzKmhz2xRfBu8li+/Qr0XUmlRLK/iWgPahwk1Z+UbUQb1+3vlab
 UB6wSYEOB/bGykGVm/oWwT+NbFJ81RhQ8jqHn7F3h1+knRmSgrJdj+ORVGDaAnJM3+D47d26Ix+
 P3veYAN1V383OI1y11n8VauLy6tBMMkqCNd3LUeXIiT/+8PCQ4RSvr82re44oiTPT/17Id4e2gL
 MW7j8vqF4xSLbEjFIAYGnMn4Ic/gorQCv6I2xrXwbXczOYI88qFjuFckEVBwlX8i4xjhJSeTHpv
 YPh2zeXAAt+N70lafV2gPqUg0ZZhscs/bto7vzQx41dgqPKXr75OPEAwcf4hSlCvW8AwiyXA0vq
 5my9t8G6uZovJC0QSoA==
X-Proofpoint-GUID: MzPSuhZz0NL2_AXJHlhtZLXz-uq-8Djs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170054

The multimedia clock controllers drive clocks whose rates need a matching
voltage corner on the CX rail. Allow them to reference that rail as their
power domain, so that the GDSCs they provide become subdomains of CX and
the performance states requested by the multimedia devices reach it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,mmcc.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml b/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
index 53ceec9673a8..664e5af64353 100644
--- a/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
@@ -42,6 +42,14 @@ properties:
     description:
       Regulator supply for the GPU_GX GDSC
 
+  power-domains:
+    items:
+      - description: CX power domain
+
+  power-domain-names:
+    items:
+      - const: cx
+
 required:
   - compatible
   - '#power-domain-cells'

-- 
2.47.3

