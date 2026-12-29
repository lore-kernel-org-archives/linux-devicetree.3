Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566279;
	b=xmLuBU6nA2vJoVRaai2dT6bP6Y9Va7ltx6jeNXWlfOTHXgkTxGlsxj3sfRsZx3s2uM9F
	 Ty59cTLAs5gGMfjtWP2L7hwhHevMYkMvSklzvER40umH7FbTK9ZZ0P47eVUOHOU/LuVZd
	 6aDzf4I0Y9bt7txIpsSULdmCwKs3MtrDZsLRjZVU/jsuW8TgV46SCFGYUZF5joKzFBG3P
	 fKm6Hef9TCv5uuyv/5+xs3uZgahDJONQ5LQSjHAMnW2MuXzuGHE1GsIYAvMeXiLUTOLNE
	 bZ9LoQpVUdoHnjIXcWnTBDfvumqDhajR2uG/GBafliuQSzK32MtEV7SK1FwF8a1v93A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cey5pM9oW1qdsiUmmA4JCs2CO9meHRBmaTxVQmETXVg=;
	b=RGVAnR0aSje/3qw2zy0m81iVF4zbvGuK8awQugMKG3cLHAeOFQnK/r2TMvy3vK/lpoIz
	 C7ooMJe/iN3JK3FO0FgBvJPnIPH9+/S0tsKHisOZ2GDzetQCFvmDUWiCYfqqay1XHnI5i
	 M7ASFSklvD0jv1b0dLOm4OL448pu0Iu83sIqxgq8pawbYR3kbGm7kFPG0Q453gAlz9HJi
	 z73T6uVh2NrGU8MI+eSZIYnwF4h7XLOA8dGYwDtNxLpFNKbtHuzoPsunAtkBLChh8Rdpf
	 yof6wCXyplrmJKCU3DwdSXMp4S3fIgOUZJsDAFmgiHmILqy2kq4MqW7NayN0RXzO5/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m+jsSdaz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hF/LWvME";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A59E606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A59E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m+jsSdaz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hF/LWvME
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBBPY409541
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:44:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cey5pM9oW1qdsiUmmA4JCs
	2CO9meHRBmaTxVQmETXVg=; b=m+jsSdazIPIvbnhfwQPT+VNoUfbwiAsd0VQu5G
	lewdpZyk6imMWzeTr6VM3uIHc82jcLPSpnCm3/+/3illZ9r67mZ+bPQ3uAEE8D/h
	aki2tT9pWSgq8MR+SV7+bDoyxcBa1yx6A/NEwNhXeXyVKi2UBVmGR+nfJ6kazf4s
	gnHQuotmJyccghLJ48fzrw7SnfQpIt71HMYi6OVgbrgteB+8nBrlObOE+FbItW0R
	DyhROPk0OQnASlqdfSLItKzaq6ydPREr7MSJt5ikVpNGZs28Sx7abfjrMKHzBQK4
	jlQzZOo2xMpbHlXcTD8pxc7ywPfEkvkzQ3i1tTyECEmILOcg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89gfkr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:44:37 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-953c4593a2dso431106985a.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798566276; x=1799171076; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cey5pM9oW1qdsiUmmA4JCs2CO9meHRBmaTxVQmETXVg=;
        b=hF/LWvMEb6AYXkyIGhuRRsoikxBEpW/k9yXQcD4zCvkmPH5WZeMCExj1ihap1ElmPe
         fqoY/2rModS14Gwx/2dR5MVHwQkPhEcCtoVOF1flQ4gF8xdbxQH9TwnSrsH+nRbRvHA/
         y+ZFPYoHwhbmgtbSQJbIEz6A4WdybRCVNduP5DuSjotSGIcCA4hESIjyuAi18T5lXs0I
         bIyMrOsBGdsyuTsbHDVjRqJY5CtPjIP8xPZ+phOST6VtpwEU/Nl2SPEV++QZ+xa47F8q
         XFVhsvUjfGRsUtxap/++SDJR3416iRHdNqDpBohfIlxTJ3H2NvQeN4EL2Ku3tMjtEKcN
         Qwuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566276; x=1799171076;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cey5pM9oW1qdsiUmmA4JCs2CO9meHRBmaTxVQmETXVg=;
        b=eaR6KhDcElTHqXwTBIriU1OJOJvPUxaU8VDs4KWLoNNWhgT2y0B/JOOQiAnxQlxx/8
         RfM4rhE046FUxTXZSmWpk7vVfgXSOWlxybWEer6/dLzg/mnEebHccsvZ+aMIvqLpljkW
         4u8tEXQUS3EXHq43Pk/5o56/26lhkls/iUszBQK7rKWl5TgGwEFCRFWj4SsLh0OW9WjW
         74Hw6v8AKCrPlmH+upwIlFEEETmrzrKvQZxKJHSOhqYSPC0vcg+wbmBDR3DgUiwnMgi1
         VASDAc5AhktiLsL1Fsg4VZBBM3rfkAxCBiVqlaA1RXrlyU6qRYs+cTwqGTQ2tva2Y1oE
         5nJg==
X-Forwarded-Encrypted: i=1; AL+hErHzf7EDjj3m6BGCngtIBcwn+Nm60QQgW0twYYwQu/upTA/3F1CZFINhxHqBxhS/LiYwMomVvYyCHxHr@vger.kernel.org
X-Gm-Message-State: AB4q+uHldE04Q3/d3AfMb1zAbuICmFZEpSa4croXbzaZHi8vfN/mk8ZR
	U7hJrZp2jft9CKUYr80Hem+ZklnOPckPfGkzsJyDRPNsM6GgeEsoEi54eZnbmUVp6WFLJJFFgLB
	ytVHA977R4KUuhI2BTe4ZXhC8ityyp7OTSZJt2iXTsss0mMtj8oEkFvdrn3A/aXTE
X-Gm-Gg: AZFdTZefXppkB13153xSCcx4iR5AZ7pRXOommQqxl+HKH7AeYOshaTyrRPPxdron1dg
	u8VrfAEH0j5ipvGQuOLC5d3m2LAnWmW5k8hyl6fawiyfT+GbfUBu4Z3x/WO+nlUrSViu3wT1XIM
	TMYqdEBvrH5A6zm3iGWDhoSu1yh7fNnQ+JNQI0PNGf4TDysLTad+TmyjVo8/sC0+U/v2Jf3U609
	1L4b9FVh23f7h5gdnMW/rBASXIIEgHz147BDLuENZ4G4ZUW+8kvLLVAgbY3qeN64AWU+OtskmIs
	k7wY0Q/SWIh9OKq+R8Tyv0eemkrCqJnUsfRSeWS2cX9ePG4gqPa9XU8tPOcThUNmqzPTNnbbUHt
	KVTe7cuJIFRTem7ZyLDDrj3+TXbrqKGgFq9GwoXtJX2QHkqckGrVcVhQZnQnVEmm+MKinUpA2qy
	DG86E3wVtSR8HGrIF58YC2NvXklej7dSxpp/BTeYj4rqHom3xRGHYLqPJi/ogvuRQiQAhGXyov
X-Received: by 2002:a05:620a:31c8:b0:952:6d94:d8bd with SMTP id af79cd13be357-95629264354mr3622411785a.3.1798566276494;
        Tue, 29 Dec 2026 09:44:36 -0800 (PST)
X-Received: by 2002:a05:620a:31c8:b0:952:6d94:d8bd with SMTP id af79cd13be357-95629264354mr3622407185a.3.1798566275904;
        Tue, 29 Dec 2026 09:44:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c755fac11dsm177544e87.34.2026.12.29.09.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:44:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/6] interconnect: qcom: implement support for MSM8998
Date: Tue, 29 Dec 2026 19:44:16 +0200
Message-Id: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHDxM2sC/23PTW7DIBAF4KtYrEvEgPmZrHqPKgsYk4aqjhOwr
 VRR7l6IF1WlbJCe9Phm5s5KzCkWtu/uLMc1lTSda1BvHaOTP39GnoaamRTSgADkYxkdouOJiDs
 hcPDaKRCa1R+XHI/p9tQ+DlsuS/iKNDeiNU6pzFP+eY5bofVeyytwwUkOXqHqgyH3PpWyuy7+m
 6Zx3NWHtQGr/CMk2P+ErEQAsChtHwZDL4jHtmSO16VePm+bs+BL5K2U5n1nj8EKiMYZ8lKhpgB
 ofG+VAdsjam0HEbWhij1+AS3AaiROAQAA
X-Change-ID: 20261019-msm8998-icc-8009da583105
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Kanishchev <grenudi@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2823;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=DYBdSjRXR/4nCEJzh7ELdOWDsuXLiBbi7zbLs4L9nXA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM/F0Hcmv8L+mtPFVv3ogMQetkiLXEqnazbZVa
 w3NGl0xqgmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPxdAAKCRCLPIo+Aiko
 1cleCACd0nHRy/vzGWKfkYJC9tk3hRwUS4aHgrAwq0Fvd8lRMfZZkdOWfBzhGa4Z3l4JUrxw0jf
 gB0KH0axBVwfUCXxxHtXYtuK08VXwh4/REm4skrAUyFWujLcOU/kefLItmQZcgM/3IfNu8ikZcO
 Rw26uXrHCn7nsUrbhXrc/sqltMpPcYkBZ7gz/kNFjYuE5kHnK1btZqZBEE/N19SN3/ExEiiQ6xu
 Zydkl0tUu4yWQNWKGCFU7ckR/lf91UqslJygKrIgV1zciIBJeGfAfTqZa4zhhDTU8ZSrHwv9hXe
 HxKGtp+CUmzoRZBJkctc8lWamsw3j1KUn0LWaKosaCNZQyKW
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX/pWOcqb9mJB5
 6XlrmAFHJUWmvXlLMOzJYwJbBhw5WBoyHeEyjeGVEzCclam9Lht4Q0rnYnlFmJj1fuPXzrUAGzH
 7iC+YanKaBb6UqULTK5/DtCanvQYViNmzGhMtL0xyDh1VVoH/gcUAbDmsg6QAruiCEH/zU2ujio
 RdvxCfZM+UyCapo+YegefSpheeb4Dyjo9FD596hGUvQ1c7AJUsViJcprKrckqAVlhgUDkAHGuMr
 WkqDuSjH6arHbAlp4aJLhlJGCUTpoeV9CfTCYGos/GeynDxqzcLj4Ie13DzkmSFZzAKkpxRZYVi
 wLBaGBmdC7gQ4GJ8wIvL5sbgzGxQjpbbsIHo3jrgmA9UmpvI4aNkcS4ImBVo02hvaqA0nzJKltj
 ketLOaw+w7y0WxVhz4YVznFPokR8OUVWkYfe+3FIYTxnPddFRvoataOrJc1BVxbqTykkK16S1yr
 re+kyoSxVNDN8Qv07dg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfXzn31nyg+OXtu
 27+ObtLWb7zX/Db/JFs6td6i7S+mii6ZjlFvQ2Y81tAcGLxM43QD2Tgy8KAv0nzs82G+6K4wkXX
 rk8A4xRp1OnnKUCwvVcLHg3scHUxp+w=
X-Proofpoint-GUID: DzraWpFgCKxKA4BX9GKjdI4yPOJhHwWx
X-Proofpoint-ORIG-GUID: DzraWpFgCKxKA4BX9GKjdI4yPOJhHwWx
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b33f185 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=Jv-6QjQgvjO2qsgLzGoA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290070

Add bindings, driver and DT bits necessary to enable bus scaling on
Qualcomm MSM8998.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Bindings: described the MMSS AHB NoC inline in the child node, required
  reg, dropped the Tested-by (Krzysztof, Sashiko)
- Driver: limited max_register to the mapped regions, corrected the
  crypto bus width (Konrad, Sashiko)
- Driver: constified nodes and descriptors, dropped unused node IDs
  (Sashiko)
- Squashed the DTS patches, dropped the Reviewed-by given to a part of
  the result (Konrad)
- Added the interconnects for the BLSP I2C and SPI controllers (Konrad)
- Added the CPU BWMON, so that the CPUs vote for DDR (Sashiko)
- Rebased on next-20261229
- Link to v2: https://patch.msgid.link/20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com

Changes in v2:
- Described the MMSS AHB NoC child at the top level, named it
  "interconnect", forbade reg on it (Krzysztof, Sashiko)
- Required clocks for the clocked NoCs (Sashiko)
- Used plain of_platform_populate() / of_platform_depopulate() (Sashiko)
- Made qos_offset signed in qcom_icc_desc too (Sashiko)
- Added GPU OPP bandwidth and an SDHC2 OPP table with CX levels,
  dropped the SDHC2 config path (Sashiko)
- Switched the paths to the RPM tags, made CPU config paths active-only
- Added the vendor BIMC/MNoC and MDP bandwidth coefficients
- Rebased on next-20261216, dropped the smd-rpm and duplicate vote
  patches, both superseded upstream
- Added the CPU route to PCIe through BIMC and the PCIe paths (Konrad)
- Link to v1: https://patch.msgid.link/20261019-msm8998-icc-v1-0-c2da3934b6c8@oss.qualcomm.com

---
Dmitry Baryshkov (3):
      dt-bindings: interconnect: add Qualcomm MSM8998 NoC
      arm64: dts: qcom: msm8998: add interconnects
      arm64: dts: qcom: msm8998: add the CPU BWMON

Konrad Dybcio (3):
      interconnect: qcom: icc-rpm: depopulate SMD RPM child NoCs
      interconnect: qcom: icc-rpm: Allow negative QoS offset
      interconnect: qcom: add MSM8998 interconnect provider

 .../bindings/interconnect/qcom,msm8998.yaml        |  193 ++
 arch/arm64/boot/dts/qcom/msm8998.dtsi              |  290 +++
 drivers/interconnect/qcom/Kconfig                  |   13 +
 drivers/interconnect/qcom/Makefile                 |    2 +
 drivers/interconnect/qcom/icc-rpm.c                |    6 +-
 drivers/interconnect/qcom/icc-rpm.h                |    4 +-
 drivers/interconnect/qcom/msm8998.c                | 1974 ++++++++++++++++++++
 include/dt-bindings/interconnect/qcom,msm8998.h    |  133 ++
 8 files changed, 2611 insertions(+), 4 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261019-msm8998-icc-8009da583105

Best regards,
--  
With best wishes
Dmitry

