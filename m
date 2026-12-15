Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336587;
	b=YW82otUzJ22JXzvlaprSb0e2FzFnfzMC4R87AeCL7O+V0nYo4j88Z28ymw7T0Fg96M7G
	 yINLVCphPffaH1QOWZuS/wuSB6qWWkegXgqcoBmLVLuFAY7LOKxLazI+4hATdqlWTFVPX
	 wTbV7IOXaKgz6mHsMFkL974rQU1DK8kMcSOgFxILAtcdFbCgkzM4UUt91VpeCM7Oj1cwV
	 OtnmV7G86tFaNG3SlWllY1PAWcgLJEp7n3B5PdXwwqfwJRBR4qnAOxDu3MLkPgUGcoMX2
	 rj3lz7PvCP+b319GxqaODfLoInOfBMVclAmzuwmdTvK8fB2lX7dDTxZoy00PrwzFGyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UIFzpr5UKQxq8Innj4O9uTZL5FKX3FeeSKkIBHzXZAQ=;
	b=nFj74TwWe50Mb/ummfLHtVgRcwnM8rT8LdATCBzqfVV6hiR+Q5HyERd2nJnHwhYgO2xJ
	 J06ziCxM9eC8eDhPXRPNj1uO+EreOkaAk1GSMPRnjxYDiHAPTFk+xT9Be/FuypsQ0fwVe
	 QBipE1u1nruDNrYnMplNcXbfV3Oww+zg+O7I11uFhGIeHoAlA+lmGzEVEH4mYBMsktPhC
	 BKwsaBzqVJz7qsbdoVNPoHWgNWHh/+fugFbVAqbLazkSj3SWRifLbsNmQkeetarmIPFBJ
	 WGYSVMJPxPj1zcdXl1UalHnpitKkLlA6X+UlZtBynOqX/qFCLaA6Jzc9wrNVD+1KgPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZcZJOW4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KSyRs+rx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3B0606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F3B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZcZJOW4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KSyRs+rx
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cqp53917663
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:09:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UIFzpr5UKQxq8Innj4O9uTZL5FKX3FeeSKkIBHzXZAQ=; b=YZcZJOW4QzySUC6A
	tXwNGzBZgV+TFQkuLV7B/tBJ9JulaPHG43QR9lLBXyegWgs1qkD/eAJnRp2dufPF
	UERNPNdvjuau+04cPWSlLtsiVIKEQiekNSGumE/B8uNpSzPqG+nwg2niY6MNkoFQ
	tKWQX0Qa2wmHlOC1tllCeFYSDJ6uP/DcMOX04mmFLxd5uvTMTUm4zjgnrI3a7uO+
	r7E/k2x20DELDNEgzt3UImZ+0/GsSU61nMvAPYAZ9cqCmGwQvAyB3GpvU2onp4Us
	EJLJigvVdLg1Nyq0LFYTIltzwEx4IUDRHSQiHqP758gu14fSDRH14NMvhUI/2y2z
	DQGp9g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgs9dg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:09:45 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e009724a28so853192b3a.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336585; x=1797941385; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UIFzpr5UKQxq8Innj4O9uTZL5FKX3FeeSKkIBHzXZAQ=;
        b=KSyRs+rxrZ5pBOGYDnEVhqMZ//9shFO046MRpNSq8rUMgdbFU8fAdC7/90ofZPGGlX
         7tVGxMXvlhc2sg1PQeh4ely/vHoneokaGMCz9GMTQ6bvR34+XGJ9gRXlXszF25tolcmS
         O+iLmTK/GHSZbGUn4iMLMRkzMNLHc0SgiY2yKf0Ic5cCCTcooUG1yQvDPBqpjifepG35
         W0FQ9fKqKnHh4OTFa6DYkQr/zKZ+BiSKxouAg89ol/gHFW0z+ONB8JSPAS55izblPhCp
         OU1XQeiPTBkzDV8qWQ+UKDXwQT9TzXBLRYeyb6PYhNDyI/NMzGSgUQJ1uQh69+Ag9nZC
         dZeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336585; x=1797941385;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UIFzpr5UKQxq8Innj4O9uTZL5FKX3FeeSKkIBHzXZAQ=;
        b=SJiuZJFC864Nf3L0dAYRCp/2l/Fg1mIfdx8WNjEQgbMADAaVlkB+CjBeSuoiO1o1Ai
         y8r7so5QmomHWdIa18SlwvJyJu2U3Br9t3JeDV8G9YE+ecCd3dYmILHwK7H6dHieISMy
         64FajLAbDVtqUv0OJWDizCBG5xqwelCoDPcVW+TcGMBC0ZehhchrxzexlOsXMwV68Cez
         mslYp3nNPRr3hLT8BYPon5NXH1M/UVKc7kmBcb0k/94XRtXHTWdTHiRpyNsbVkIusq+l
         NC+G2P8YvO1bnoC/Iodh79Wul3G3XfRz/hSrHpRDTyx1CLEUlttfoJBZgxn0AYRZfRwO
         H1Pg==
X-Forwarded-Encrypted: i=1; AL+hErFHzDNcGypZ+mrSz1BodYJxOqPseSF4rSO1mb0/TquoIGV36BYeHY75L0knWs8DCTCyEb3s3ottEKkg@vger.kernel.org
X-Gm-Message-State: AB4q+uEYnbhqKolqOvNvvdd2HIyOR6fv7kaPy7kTRaKU4bHbtwit96Ll
	6dW1JRFbcVqBcFSXTrn7M0UUE/JIp4OoZQstrGPN7SPq8+CLXTYh7w73Ni6n8LypwSflYPLU5LP
	J6R26N06KbXMkZSJ5287/hPGhPpgrJjzgOhmGj5sfLgX0Odl/OkVgdwNcHdCz5uVj
X-Gm-Gg: AZFdTZdIwxuCteUCv8jsioFB1hzZNPxbqEthLnhcKk6aJYz7DJnJx2DcXwZYp9IRhaK
	lAhBpQwUhutPiY89l8luxYCOa8gHjbzLE58trUyGgP4F49RKEHucCfnGti2RmsKOVxHZSVhgnrx
	K+XXg32BZj2wdWRaR19qAqeJwVoxYK8Ddnaka8x4TSZ4NnzU7kh2YVy4FVzNYtjn3SPYoyj2liA
	mXqfnH3nrFooLIXHkfQwTk40sjwHAdapO12tvirqjnelPSIDnLYljtmvnMCqRrS6rP/rrSXUunw
	Wskf8vmvpDKOJTFrGXWWZrQo4cHRgxYbHtwt/l640lEbl1lKwA8FFkEB3v7St+06SZeiupBMOAj
	t5LeGrVXHyLfNbBDQMJxjAcf1StBvHVxofskLmIM4qkjFvlrC8Yn9jJpDf2qVwWkLb1Z4RJkg3t
	mADpU=
X-Received: by 2002:a17:90b:1b10:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3b8ea01cf3dmr7351599a91.47.1797336584570;
        Tue, 15 Dec 2026 04:09:44 -0800 (PST)
X-Received: by 2002:a17:90b:1b10:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3b8ea01cf3dmr7351570a91.47.1797336584078;
        Tue, 15 Dec 2026 04:09:44 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.09.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:43 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:38:56 +0530
Subject: [PATCH 9/9] arm64: defconfig: Enable S5KJN5 camera sensor for
 Qualcomm boards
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
Message-Id: <20261215-hawi-maili-camss-dts-v1-9-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336538; l=734;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=ZPzxFAA0+Bnq/CstMHgNVonwKAxbh3ayohvO85t/dKw=;
 b=vpAogemSK6hDnRPwCauRYZLylTjGIfSj32Kp/zwcuuOTTuQ2k6DRXe7NVNGtDFj73geEW1HIc
 akM2NefhBZRBzGViEebCaahRObL3zkdafuK+9HEEjRTF2Rcbs05GRis
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: Gn-7UuTbiL5waSLcaOYbaWKLX7duDJyq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX1sDMVMtRvfz/
 OMsWxKd3gmH6tAJu0eJqCV1aLlHg73jj8qJhNzUCNz0WCRAe8rNpFwDCyG7fTXVD4Wwi+YMUmVC
 noiFNWRaookJjpoc1nE3T26ksOX+mlc=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b212e09 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=xpjZ0Ymiy3z0-qgt9i4A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX4pOyvx/7RzWi
 OwrQ2HkXuJ2+cI66Jus76HdkWS3KJ0/c/gzE2J9CCb1l7Wl4o3OqZUX8DiYJF/u5loxiHTn3JwX
 kUA0aTISOW/hgoB0wJ+CSVgXJiDAocT+15mIcgsvMpZcIodfUkUNLZSBY2fFX28VwmhgFcHOwd5
 QH/IQPSic9cTdsA88LhrbRMDPZv3MVjuZkvfslOXss+UaT55jFAKgTndF87hOu5z6q64yl0SGZZ
 OELsztbNg0U20vb3i8lgWqEa4nsnXEpd+LPKkGrPziPPQ+T5N4IGvsbU1gRYQ8kjgDUT8PjmDMV
 UXWFQxlDFSGGMUlgZtRfUeDI1igbUhy1EfyNnD9RnGPltNL95ooI+tQTqfRwhJJE+yiyPV4n/un
 rxsTO/JByWoe0GOQ7+T+zb4LNFj1karYnzzs99fz/lJkepogzJ+RiGzkWG5RJWr4VrKXJXgL8+G
 2gy02xw5MTiEdU1Mc3Q==
X-Proofpoint-ORIG-GUID: Gn-7UuTbiL5waSLcaOYbaWKLX7duDJyq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150048

Enable the S5KJN5 driver which is used for the camera sensor on the
Qualcomm Kaanapali, Hawi and Maili MTP boards.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff10117e31d1b2a2043c0b10f9b0e3..168632e3b0f7fc8832c127e32382f969863fca23 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -976,6 +976,7 @@ CONFIG_VIDEO_IMX412=m
 CONFIG_VIDEO_OV5640=m
 CONFIG_VIDEO_OV5645=m
 CONFIG_VIDEO_S5KJN1=m
+CONFIG_VIDEO_S5KJN5=m
 CONFIG_VIDEO_DS90UB953=m
 CONFIG_VIDEO_DS90UB960=m
 CONFIG_AUXDISPLAY=y

-- 
2.34.1

