Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613544;
	b=SIP7qeKT/H40ndG/PrfX/fLvid7vo1ogNwJbtDJ6E6vJ8861yrm59/aX4Trz8z/FjYqe
	 5CKGUOV4v2jQZCb0cFK60PZriiY97rSGoU9WcT84Iuxgsq9gVhXLJkKrnPrpb58LQvRYe
	 wLQ+WzUfBb5GWhfNhXoE+rN3VFERlRiONuEQ3ZqD9YgtgtRPuK5KAOP8WyT4qk9CVRaGS
	 9G7QcUkO3akj2aF7xif5Ll6wFaBrqa9JKWAj1KhVl7J8gdH4EA+qQUJsYXQv+x3HwVmVE
	 nITHxdNTN0uaobCTuxSZlLqzGBFcWB0nMTzNkGbsBFfud25P4YkEjuwE16hpKWIXMWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613544;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qWkCq/jQWbLW/a1SReo4NBIoRuMtpf24k03PBvqRFPc=;
	b=Ztm9TOhB9/JSQPi0z7iFfyTOg1w1Az2wf7Lown6GgX6msMWs/n6llV+qlS1DjPysGBdn
	 FQIZJi0GVt4RdAU1oRISPl6xNDJnEGf0N8pT+i1iQiy5hvTr3FgbrU4Q7Rul86nooUSm2
	 d81DRR3NguufX8XQUkdBHCQpCYUhqsDU9pFcY+Hyp6erzuZpZ49MQ4uPe9Oi79m87JM/y
	 H4KCg0WE0pIdo3kl+B6QTnKswepF7z5Ye56e2es4rdY0fiZEySfi0LkFyS7rskEMsLMFs
	 +VHuWa4SL0fcbGIetWcWhNPEuVPBrSmkqsYES58fg299SphBo9udEJEO8D+o9s1owvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RMrVS0XR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ta57h19U;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8279C606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8279C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RMrVS0XR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ta57h19U
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a3nE339735
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:52:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qWkCq/jQWbLW/a1SReo4NBIoRuMtpf24k03PBvqRFPc=; b=RMrVS0XR/tj45Opu
	2D9f4JhckBZur6DJbs4J0S0Gmy/PQaB7ZlqiPN30MJIpW8g3zXO/v3H7JrXPlUiG
	VSc2aN+xuwyjIj0WCo221FdRp+2HxCLdmN3Zc3G8ud5G5hjQ1E+FJ0UTJK8vux2v
	Dwk9qja+XIKF30I58j6e6hwW2knInFcMK7dy/nPH+IiV/6rfTUiqaNMDvrlIHmxj
	CngFEmMbNHzpZWOTSxTMY3MwPxu+0Zdrfo5dm13fctQ6olwvjkr9DsBpErm7Lq7u
	pHiPLYQRV4lDZUWed3b4zXix1OE48iFbjExS+WufAlwZWtcyg0S/FmPRC9lWR3ec
	EojqEw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnp9s2s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:52:22 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so7301043a91.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 22:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798613542; x=1799218342; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qWkCq/jQWbLW/a1SReo4NBIoRuMtpf24k03PBvqRFPc=;
        b=Ta57h19UAKgwgm9Zi1ZxTIAfEK29XX+3IlQFbHIT1M1805JrhnBNsvJMnCJMxlsW8T
         HlO2kT0ZMR4diX0k54itLciEeADwuc2S2RsKgcmZPl8odBO8HMaO50BllR2cXb5ygI8+
         WdC9etyUIe9e+1By+Aw4aC9Q2qMU1BJhv56fzH2NCZ/Z9D1ixFaj3RJHmNFA8Cy40b8/
         COUGUl3QZR2qG5MjeMh5ZUaOXkrEPkqB9V2EKLaw3xVWz7CoUoT8u3ZB6Hb+fJ8XsiC6
         kF9gpggBbOpmQVP3QGkFs9I4H9EpkdlLc8GqOYqzag0gWS9q27N8jWGzp4NbF3vf+WZr
         0PiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613542; x=1799218342;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qWkCq/jQWbLW/a1SReo4NBIoRuMtpf24k03PBvqRFPc=;
        b=std8pkUZAy7L4nUjAa9vyJyRBDQi2gezDph5fGTSX/skztgofMF/pxLhtYmReo8DGl
         DuZuoALq2ceqiHxMDjUoBRzBQwOzyXwJrbPAjs8XZkEqGLzSVRVajwSpMa0katMvmYba
         NyKK7W28cqbhrdDGgyMWSJnyd0bnleMwWwJY6QwS2TGUxzca8rcYq4hbEtzM5mgOU6bP
         hl3yz5KBoiK2hsAt+SbcBVcNFgsME24SGNKtUm4XHWq+IlixntFofd59Byac60q43Imf
         +Da72UJL0elL1ftINDV35mAST4R6C2w0hT6bbuWvCNQZ010TReK8jEYCr1Uq0Rc2eq56
         Ffwg==
X-Forwarded-Encrypted: i=1; AL+hErHLI5mJEuCAZG9ihTXUVzfXEKpA7X5Oa5dfYnpXz2VqN4hU3QtudxmR5MbvP1EPNv42tRZ4NrUhoFZl@vger.kernel.org
X-Gm-Message-State: AB4q+uFrMcAZ41knLiGOa11tSYNwp43IOE/OkBWPZr0iP9tUry/XWZ9o
	ZCsfjYkl+fBWtrHyMGIXsRPDiY1l/moHSB1xjEQ76Q78reqZwU3PcwRsbPYAbl6eXpDVhtQxHex
	iKf+rpA2YuFjzshq6pSZIvwVJ04lkLvK8G8pYzeSlj4X0l/LvEgU+am1ELmOFVsDl
X-Gm-Gg: AZFdTZfCG4VLiuDTpLfr8pIbbY5VrLFqJe8rmfUw9E/xQjSykC1D3RFTLD/k5bUF+M6
	C480pRkGIYEOiv3fpxIXnTljXeFrhwTn0wlf9ozqo/1Hr21deasZVAxKmft++Z4blfMGxKL44n9
	feYD+6MkweZE2mPQRn7LklEq802zSOqcmNP1Efp9V/155gp+HM8jAPIedw2bI6rObguMANnMq6N
	ITgb6C0C5RkiePgQhnog6Dy7Vkj5ATtZo6fBa/VlOZU0qiw18SK3/0/AFmhqrFtjXgFU3i1adtE
	lZUcdiMh6PjwBUVLDe97kq8QlnAdIJ6NBhM1Ft92BrYtK/8HzPNmk6xQn0fOcYj6EhEqhAdN3O1
	9EmIhP/G5OZ7Y3J29Iqaz8W8zPDSy/N/mmLxhZUjZ6YUMOQQqu0F9fbv7UtKtFksxOm+V/4NH44
	2lTPb8jzVGkksPL55UxA==
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id 98e67ed59e1d1-3bbbb7b6ffdmr20546432a91.43.1798613542177;
        Tue, 29 Dec 2026 22:52:22 -0800 (PST)
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id 98e67ed59e1d1-3bbbb7b6ffdmr20546411a91.43.1798613541673;
        Tue, 29 Dec 2026 22:52:21 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm51135838a91.14.2026.12.29.22.52.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:52:21 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 12:22:11 +0530
Subject: [PATCH v3 1/2] arm64: defconfig: Enable Novatek NT37802 panel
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
Message-Id: <20261230-b4-jshekhar-maili-dcp-enable-v3-1-eef0f904c981@oss.qualcomm.com>
References: <20261230-b4-jshekhar-maili-dcp-enable-v3-0-eef0f904c981@oss.qualcomm.com>
In-Reply-To: <20261230-b4-jshekhar-maili-dcp-enable-v3-0-eef0f904c981@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798613534; l=738;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AyixnO+xCq9zQQAlD7IlS16+W8Hm+p5fFlSZ89F/5F0=;
 b=7oofGKzTmn4EeloZZJluvi8+m0TS9TTQoKbE9Zpd9/J172+gvflDRP3D8OI5wutqk3RMwTsGs
 dtiWSzVzgMiC24nYLL0qq5lue0uQbvfqUvWQ/RlvPCA6CvkUCPc3Pg1
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNyBTYWx0ZWRfX2Eyr4tMDXgEw
 gdekHRcY0M5IARzKlqwHWzLPBDrD5Z7pJifdoGM1VNYOSBdVrDvkHsC/DPIxBuapdiv6k1VdcnP
 Ou88ArK/UUIEFCBnhcAxtVNUfhn77dg=
X-Proofpoint-ORIG-GUID: 7Xbnqc2dpBUyKLH1eWKF6w9DB3R4TlZX
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34aa26 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=XSeZUAT1QIYi88P3lk0A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNyBTYWx0ZWRfXxHVm0zsaS1UQ
 GggtJJ+6Or+dOHUbL+7hZPYmc1u0HwCzzhUsQQ+yiu8uaqorXHBaimd5KHuxarJpDz1kj/T3one
 tGAWFoaNEG14RypD9tFkUIyGJO5fMrylyiGMcB4Uyxe0GEBYQUwELIGcuoiFnyuHQkrs8Xp6MQo
 oKwu1or1bV/MmkSTRmHxV/VapqHZPDITslmZ65ov8ZNzY4YV99SoeNQ26B0MyRp+jc2PZ5E3LOH
 LwGgUZVxm0yhYBdNcw2TEH8+4r3lo86XCkEyAzbUO/FosFNyJg3jVEfNhQ2HaDbg75zaXiKlv79
 TT3/R9cIrpW0JyhhuUYgkGhOyxHS2AWcSteeyLHv+gEDhvZGkkQ+4md/7c+kRMnMiNmOdCUaNax
 ukvm0T5VrXsKXEhIKIFvubUSMEqIDBuSTFDOI6zxJJmiFeKA0VuTJQL6CnCz9fcJDUQeaw/w1jy
 1LQXqZRiKV0YPpBWpzg==
X-Proofpoint-GUID: 7Xbnqc2dpBUyKLH1eWKF6w9DB3R4TlZX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300027

Enable the Novatek NT37802 panel driver as a module in arm64
defconfig.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 40202afc5e83..7cbacfb965a2 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1048,6 +1048,7 @@ CONFIG_DRM_PANEL_NOVATEK_NT36672A=m
 CONFIG_DRM_PANEL_NOVATEK_NT36672E=m
 CONFIG_DRM_PANEL_NOVATEK_NT37705=m
 CONFIG_DRM_PANEL_NOVATEK_NT37801=m
+CONFIG_DRM_PANEL_NOVATEK_NT37802=m
 CONFIG_DRM_PANEL_RAYDIUM_RM67191=m
 CONFIG_DRM_PANEL_RAYDIUM_RM692E5=m
 CONFIG_DRM_PANEL_RENESAS_R63419=m

-- 
2.43.0

