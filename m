Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536748;
	b=iSpmVmatDymBUUZpQdvdw4Cu5yT1IhiMPohY/WRGNs3YJXiJJi3WFtp7Mc8gelji75+r
	 4ukvfvo9pUxLtScwDOFBt2pmLNgd4Z7mkE3L4Unmzowgp1phXlQ4xxRfZsqMUHZ78bgop
	 21sp+32I3M9qkQfYxhsQC+65ImLKjGZar7+h80WBIDT5b0bUgzLVNtfxD9XBj/ATOJlEE
	 FdQIimuLx+eymWkXfNT8nsvOM+6lKfgU0dp5POcg/ecjC+OUMAtsd1vSnp+tFeLwLwNCs
	 papJ+jDHcL06SKR2YMZVK0wYGS6jOxbHRGZgzn0m8P3So+aqTRHcH1EbFGthiItb6EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=;
	b=dIBnHC1ZHHJV+vxRDv0YWN/426qpD4nWUsxYp+x7cgppX/1/WwKurLp8gjBJXOXKQoH5
	 na1DYE2GaidcE0JqvzNHUXAgzMW9dTZdOJ86a6uNVQBQTDudgsxQXqn9ue9uKc8a+q6zz
	 xb8/VQDqEb1H8s1tpZiHiyIpDIYvmmYv47ufCZiXYgf0IrU0G5rmOPuM/TeQcs1HaLaUL
	 Yf+Hdn6mzRBgAQ+toRJYqt38silDANgCoJmvvlGm5M9PCZJm8H3XZf7fKXhVjYsxy8rXh
	 dxON+N7s2hO5MVTycsUthKol1OtpxOpeXyt61xQygh77R2XYxYnuH/VWR8+6V20xx4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+9Y3bsF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ETr/nSOD";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E65E606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E65E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+9Y3bsF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ETr/nSOD
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJahxq224422
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:45:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=; b=D+9Y3bsFAG3EPyrh
	T7K49tkGUAc7Ik4fwXPDbHtkmd0dyfPZmrLvqbC3FV0p8XpcFpBtxwoEQdELJBRi
	pmjtIaEa7Cdru/wTHSyc62xCeDqxlV+Zflj5znoTq8CZlzE8CWi+9oaBe7fYYLpd
	w/USPOgDrvxr5ldVlFNniZWXx9pV9+suzsQNZ0cGZ3lWPNsvYEjVTQXaNFtF0N3P
	nCcMiyV/GunxOeR1IJov8GDbChCpd+xDUySuDKI6xsbZypM6fL/lTF02z0Ymto0W
	DeWX1IqtXHEn+AesCqxqF6oSzpk/TfEdef0MBbrzpE/9Mcf5WPNnqxOFg/o6xHIw
	ceG7Dw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq69b1r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:45:46 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93cb7f9bb86so220144085a.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536745; x=1798141545; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=;
        b=ETr/nSODZpOOMbxSbXFKdqIg7GpOv+dv4g3liTgJhcx6hGqLYLMsRKIYmgQfVmqs4T
         3EbpwrryZ1xoWS5IwzaVAcKacN9In85CYzfyyLwLYO/NLj5WPJLAEu7UiB2Tebvy6zZn
         bCyI2uDG8j0nGUxe+fKOjIB9A/Bbs5aoM7vHfT4bxpHNrweE1tUnlIX0/cUym5Op3Ept
         MQ22HsqUo6tZ61U4p3qM2WU8frjyIl+QaLFnFR6YAszsUp6Notib+jIW0iZo9zQOVyDL
         lphKcxyBlxgB4OhWr9y95zbhZhZ/yAlNjRg7Tdl06pd6KhL3X8sJb6WcP+TTlh8Rordt
         FnSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536745; x=1798141545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=;
        b=pL1kK4rueAniZcBuOvtICw+vxwR6Vt06U/EolX1d07JNoUfTiRJZXh+wZkiteI99zd
         dXHUCZO1r6ggQu7bI8AJMmDhJlXCOvPQDgNkGb09WN5YblKpFX0v4sWeRGDQfuuMrjbN
         H2mrJ+oPjXvtdTh2sh7P3vTZeOI85TSui2hzlnjNawW9zwYoqgaRwIVTALeZFJUQpm6T
         o+oz1BPfc/MJai0jlFnLsWFxZCqSPn7sG3jgAa1PSApqHUSSZF2K4bp+3mzft9KZDnSv
         Xd4Za/WRmza/Z/wSApramN7nux48O9qaMND1AnF7YbXpAqIYrl3wC0Gjx0tBF0fqtOaB
         Kj7Q==
X-Forwarded-Encrypted: i=1; AL+hErGa6vTpZURutB8gLswP6H3bePwB3dZY5d1r6ybxoNdc6lGiEYDZyq0v3EHFSGrEWnBSPlkdu+DvtDKf@vger.kernel.org
X-Gm-Message-State: AB4q+uEGNXXu235QBGXBXlD14OvKS3U91tmhnlKwmemwP+9BDg9PUgfy
	5f/OhNr+4ZoEABheiJ2whwUYY9AxbkBksL1FUQsdKWOTwEzwo254yrCZdxz4qX59TqLaHtnUOu6
	kyQfBE6qtaThgtYXSxGX9xdTod2Nw6rUPcSY9GVjY3xhv5jSERgu9D2ronDhcAGbq
X-Gm-Gg: AZFdTZcocDmRi/qUU+EFsFy0WQARagQF0LFc51nsPNjXV+NhdUqvYrknuQ3ONDHoA9Z
	b2iiWoapzkIvMSE+okFhH91C+9J11jw82powT87y+yt6vIaJA6ggSh4Ijaz7wgxC/kRLfEjasta
	CGmf5wIXpkYennFLmRX5QIPLdYndQaDvw0ZfLN2ROeyndbhqd8Qu1AyMbEf+cRsowkAJTaSVnkv
	hfiV/5f2zC7c1GuuCdSXagP5Vv+DT8RdHzAsosnfB0FpS7sJZxEGnUlwHm6JBIEm6b5t50zS/bV
	NYPlDheCqfpS6re68Hzoe9JOFjxx7NjResrlxlU5FC+yfAICSmodi4nuxzbpawhmpH1j3d2H1hC
	Gpk960NuagYrsWX7Zotv+S3Pu4VA9i9CUABzMCiE4lP6v9Ov6uqi1s83+hJHULiaVyWir2eF8QB
	laLwBhUpOG50ciK9cvK7NwFz05ecdbydgGgDbHbeDEQ23iw3LlGrzo0++dvm+73ABibRHBO25r
X-Received: by 2002:a05:620a:288b:b0:93c:c2d5:1ae5 with SMTP id af79cd13be357-94f0e97916cmr540615185a.7.1797536745414;
        Thu, 17 Dec 2026 11:45:45 -0800 (PST)
X-Received: by 2002:a05:620a:288b:b0:93c:c2d5:1ae5 with SMTP id af79cd13be357-94f0e97916cmr540608785a.7.1797536744837;
        Thu, 17 Dec 2026 11:45:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:31 +0200
Subject: [PATCH v2 3/5] dt-bindings: remoteproc: qcom,sm8150-pas: Add
 SM8150 fallback for SC8180X SLPI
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
Message-Id: <20261217-sdm845-slpi-v2-3-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1417;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=nuOxymRWzGBYWZN3eBrKVV3b7zBmPpu/4iwqWOiE03c=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDve4pcB5n7hTD0hvfMdevcf3UxQZAqVX3/Ko
 3JdOui3FJWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73gAKCRCLPIo+Aiko
 1QfAB/4/bYmYYCFQQ6PhL+V1kHseuJeOqvB6R2xJz1j+skFC0/lG1XrdgO3l/z8pdCi5p8A/P6t
 oYNihViq5ur57gU2FEfctbgW3DQV+GP177SeE6N9TiR//CQW7c3veO3u1dAmfTF4TIIIZhclD8Q
 q0/6kdiNBd0XueOZQnkdyJH8cJbr/1UhhKTUpokfvZcyg8xSvdFN3LB+Ijw0T6MEdq6Fty4Hov2
 LzXFTtFqT8qxTP68P2H5XEKSErxGSNt7QXDZX3on8rdG2+gp4Fmry773igRLjcGWXk+oMX4q6Ix
 y83Y/nFzWWld1xgsFP8PDJiHc3U5+pB+j/CQs2KUGQ5V0JCu
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX+PpFVoVYqkHy
 Vc2bph9XEPWehLJQQsmBfJS85rMLuoatLXLrmxcW56c19gVKYSY+8IvB8S0oct063jQydjFc6V2
 fod2JN2Lhke3Uw9Mpt0W8hxmhSDvNVYj+CkXgNDlHi93nahClmc0vcIFyPUTciORAznuEr83Hy1
 lxDgf/9bls5BKm267rXe9riE2YGyo7tEtakrioRQlht9+XgwPY6RUtGyRoytxh+DYclawkKzT5+
 7/x76U5d5veju+b1irsFHVk6J7lGQjmimPYK5BGzlCG9jU3E997TIFlHKG3V0Zi31iONekn1MMV
 /jqGOjicI/4AxjkaO5KGIJtdSbenQ0mYACdvQRtoe2uvjyf2wbFtvgie/RY/vUGBVIcdqC7dQVv
 u5Uea/D/jBXABcc7qzgQQLm8y4a3m5dhQJxToYtT7lEaUBine+12qVLKscpGBcGy9oHTCK8pxM4
 szAJoBZlWzhCwBfHlKA==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b243bea cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=9dXi-s5FyU_AJc8qIs8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX7PhnNf4sVmV8
 y8Ew7S3t7xKZ0py931TqmROtEGQTy79U5LaAV7zznz/gmNGUP73DSGp6rSlb50gS6HEz28h7f2Q
 2+Esi1bmVYtaVFsDs1qRftK1sRWBF6I=
X-Proofpoint-ORIG-GUID: 4TqsWsNxf_SlBvUEFeE5Z1aoHUQWSk2g
X-Proofpoint-GUID: 4TqsWsNxf_SlBvUEFeE5Z1aoHUQWSk2g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078

The SC8180X SLPI compatible is documented on its own, but nothing uses
it, and the SLPI has the same PAS interface as on SM8150: the same PAS
ID, power domains, interrupts and crash reason item. Make
qcom,sm8150-slpi-pas its fallback, so that the remoteproc driver doesn't
need a separate match entry. With no users of the standalone compatible,
this doesn't break the ABI.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
index 5a7c5f8c92d1..e97059f52585 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
@@ -24,10 +24,13 @@ properties:
           - enum:
               - qcom,qcs615-cdsp-pas
           - const: qcom,sm8150-cdsp-pas
+      - items:
+          - enum:
+              - qcom,sc8180x-slpi-pas
+          - const: qcom,sm8150-slpi-pas
       - enum:
           - qcom,sc8180x-adsp-pas
           - qcom,sc8180x-cdsp-pas
-          - qcom,sc8180x-slpi-pas
           - qcom,sm8150-adsp-pas
           - qcom,sm8150-cdsp-pas
           - qcom,sm8150-mpss-pas

-- 
2.47.3

