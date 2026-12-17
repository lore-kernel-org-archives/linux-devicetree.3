Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525227;
	b=cgOkKwkKXpr1nXnvNwgokMoEOsipWb0gpUN2Y5v5pUkmtiC5Nt+MiFwHQ7NupmThtW+a
	 6bT5qnsbBj+6oUKLw3mu8bxryOSironwmxCVHTEwDLXKNRDjIX559gwSLvaVhjnlo+mT4
	 mCAZlS0AijWcZOc5sKu3sTNqWYKS04j1EWeIs78g22GdrVAt+P6/TeODnMTnIxKjSm35P
	 9o7hJeLsjrn9dhGWPQWccmsRwviwpJMM39X+jITfudWBHbFsEnFP6xBL33q3+hh2HYxPp
	 MBYvFCiOkRZUVyZJWzlaNfKb1KihH+CmaMSx6rKg3c1JbhBHCxcGGbjFIEyaDLpEO6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525227;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pSFhBVzvoU5+5LzW2WHSC8aljjUJ0Q5uAspCoZZkP6o=;
	b=aClvqtXcgoGz5bQq8G7IXHLBd7Vdf6fCx6ZzNP9OytA5acYgu7Zv9olvqMekSnVc1Bm4
	 rofdcW7Y23M3bN9OOZBGHYl9sE4vTua1+HXOI+9NlSpEtnbIYFFQOSG0P7upwPnNE3izy
	 pjJlwzSWpfBLpP1x896Yx8W5RUIJIPl9U4OFdMHseUVrvawVxFbXmqzickIRl+a3SZN0Q
	 6YbcpDGdJK0aZU0FRomjhnbHNWiRNinKXJyk+Tz3+sp3kYyzZJ2Wc0nddWhgKTuJtq4Wu
	 yDc3NtGjLFEL3FdROwGWi1SxOodGNRJBqPRB58cC3UdPkOgTTRxFoOx/m4mRV4BYATA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VOIdKui9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zg7ck8T8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A3C606A323
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A3C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VOIdKui9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zg7ck8T8
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFccqg2503794
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:33:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pSFhBVzvoU5+5LzW2WHSC8aljjUJ0Q5uAspCoZZkP6o=; b=VOIdKui9vDmZ1kbJ
	xhOaedu8Fa6b8cTF1I6j86AkMCqno7hUO9xGro6szfo8k1vfSLgxVxUouzpALe84
	mNeqU8xsZjEaFFh7HD8s+3ZaPmuhMP/N98MxBO9SgweMQA2/YKLr+1bVei7UYhMx
	2aL9925BTo3bFqhPehusYKkvQtcscEez8bn55pvScbHV4+fcFr2pVUlR0Tkh85FB
	7QddhU8zQjqlOZw0LSC0NCJjjzib9QF/e6h0NGGsJ5jcW3CdWTF7KFXZsQ/PMGH6
	gywnuCwy3P+oY/6YwuqNQVkClGvTotKR3F/vgaNm3Qr4Y298u8DI/sPUag4gWFMs
	O/kEkg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxtjw3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:33:45 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso968315a91.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797525225; x=1798130025; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pSFhBVzvoU5+5LzW2WHSC8aljjUJ0Q5uAspCoZZkP6o=;
        b=Zg7ck8T8peWDyEFxCm+kM5gczFDgV0SiNFICTUTueblzFcJEUptRFGECZNxoH8SKpu
         j5xFWI+HotouUuhBgEEV2r6EqvgY1zzYO6ez9xWHDDjAXGsl8iy4ODtHt+NNDl3L8wia
         Af5fmRD3xByTPFRDQYeU6xzSLXtZs0tbRrzkDT4fy5kXeoKR7If31WnaE1bnPqBis1mN
         Nw6k9dbezHukueJVP+V0qMP/wRZ4eJ7a5xyfhyl1ZS6FGk9q77Ck9UVDynS2F0GiDJIm
         oAAVS195nmlIyWtVzrMpNhsg9CT/3cB5p4+ug3NxkWvISGk1T5LjZ6FAVx+oOhHEhgfq
         rsIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525225; x=1798130025;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pSFhBVzvoU5+5LzW2WHSC8aljjUJ0Q5uAspCoZZkP6o=;
        b=n9funrpQgvVQ+7hTasQtw19f2YDxtFltF+PDaK/posSuMj+PoeQQYZHWdBr+qFMndK
         5fNKGlufClQJOfxEpuSt5Q5RIbwN1Qk08/9nfQVvTyGw07inRGJ/4J5IaiMnjgQGa7+j
         8sz/TPgpMPcT2NHtkdzHJI16QrbwhPbO0CfjXFeB2NJS1OjvuDFpY6746Gj8fmgw/rbE
         UDq7DE/KU+XBpyVqZp7ZPf1KHeeIUAkomXUDNaRq88fjAHNzcsHRrIufjEEqnHcjrtEp
         1fiw4NvlR03gAqgngYnrZIcTBf26khWzSdulF/vMhjxmv+tvlNV7TwY2nvM1dMkW6Sw5
         9uCQ==
X-Forwarded-Encrypted: i=1; AL+hErGwca8l3/Cw0eHnHX69UE7TuW3S7JixoVIkYgj4YPI4JhspU6rM6PAS1/pmT71hDfgAmn+5y1u1mfrV@vger.kernel.org
X-Gm-Message-State: AB4q+uEXIv2Wk6G4ghs4bPSjqsoO+C6gdIxVe3po/fUDbZAO87YnQ9Nx
	wXlfV9ohu+Okw5HdxEeNIDJDjlU7ksO7ocv2o67XDdki6pUkbWL90CHiigwx0GN8yjgD0d9yVeh
	glNh0LAdSlLuPoKeOmMNE+v9Yj07SQJVfvZ7VgDxg52j2BDsrM3pYYCw+p9I8nYi4
X-Gm-Gg: AZFdTZcFpeHDU87PhJtmpGXd6z4mY8qZIcEcGft+kUmlwSuU5ePTXP9aGDS3m/Eg5OZ
	uvMKHULCOz94t4qJO/he0tz/gTN3AWbKXkjK4xeRfhmaVwBDgX6/Y2CjWy1vvcGVBTXWC3/tiLu
	aSB5vhpK/mvs52rvlhNv4LnPJrtPqJo6j8O6sQsILV7NEElH6X57UQXAxHtnUjoYaf8kQzEnABq
	Jab0tQBgAGsEGyDydW2j16SoWiskjCI8rbnL/CVVEjblZAS2W7Nk6PxwROmeTEHsAPBXyvvBtQE
	+ntcEZs1IPRB9KJn69m/Ag+OHZ9+/ssIGZLP7hQ/3lKFFa9+vPGEVu6dQonVSKe0WKJ4NmfgupP
	R3rNq7X2oWLVVaY1escXpNoZ8zBlWXyHfGFJOKv1miOtfEtfRLtp/cONVcNH39Fvs5+6BV1MkGc
	W9xDACGN/93aSdfC2QHSwD
X-Received: by 2002:a17:90b:3d8a:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b9701a4dc7mr1814532a91.46.1797525224903;
        Thu, 17 Dec 2026 08:33:44 -0800 (PST)
X-Received: by 2002:a17:90b:3d8a:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b9701a4dc7mr1814510a91.46.1797525224375;
        Thu, 17 Dec 2026 08:33:44 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm8976692b3a.29.2026.12.17.08.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:33:43 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 22:02:56 +0530
Subject: [PATCH v6 5/5] arm64: defconfig: Enable Qualcomm QAIF driver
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
Message-Id: <20261217-shikra_audio_dts-v6-5-d316a60a2e4e@oss.qualcomm.com>
References: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
In-Reply-To: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797525201; l=731;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=HHDEheIKK1ZOUsOvI3R7ftYH9jNDwC/afl0yLI5vmsw=;
 b=D6jn1PNaqYSdFGJw/baNL5qZiwTTiTX0frL/LaDZ/0etGCypA3b3IeCgtLbDwzzzDzuQOkeQE
 /ynXY7uETcVDyHadZoUtirg2GoxCol7zbbz6n7wkWVMSt0+1TIEjZ8m
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b240ee9 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Y3po26Zntl-QirP-WZ4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: gjzQetoHzAUK0WInjsa_B8sd6qjomYua
X-Proofpoint-GUID: gjzQetoHzAUK0WInjsa_B8sd6qjomYua
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX7YggsVe+Fuxx
 BbOumKBsqZltIS3naCRS11xbEjHRiYsfwiS4gLgHJhuvI4c47UwOOXsBHfjixSOEHOJI/YJ4Bo6
 xOMMi5ukfy+6zA3Yp50FbtI5L71fq7sTB4gxTCWu7EwC+SVNEnqYi6BSf2ICGR4iAuyPD8XZXui
 9hy0t/9E2+bbOUTedMBAQcuHyrFpYb42QUsDz/96EHWiR7NOUBy+BIM8Yy5sJ0DCx0vjg/UoF+N
 yWl9ugGo8Krk1xVsOMnG7/faJRVwwtmwE/Jvcm4De5KWjLM+w24XEkPv7+EA1jjt321a+vKzfYO
 /HGd4qyKbvVjfR5ICNC5Gs/T0wRdlSlGl9WX/FV+TPlSVwD6JPoJxOdMOAbNLvhq/ifC8zcGIlE
 KJhC66sjiDj+aLIqOUUrr12c5hDrENmygzTJado2QqUqTRjaFVYJAz3RIqMp5IjiCygfbM7rIjL
 hSLZp32wobX+aFf+W2Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX5UAnIVyGYquf
 7u33rJ0wyCb2FLHIYdrIQ6AvAua3rUdTtYwpHKhSFrZt3q/8aaCLolEbXCasSyqFtVzHmfZIpy+
 /SSi0zA7+i1DvDMG4HO5Ke6IbTtqxrs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170065

Qualcomm Shikra CQM EVK boards use the QAIF driver for Audio
usecase. Enable driver as modules in arm64_defconfig.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..f440d42815e3 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1131,6 +1131,7 @@ CONFIG_SND_MESON_AXG_SOUND_CARD=m
 CONFIG_SND_MESON_GX_SOUND_CARD=m
 CONFIG_SND_SOC_QCOM=m
 CONFIG_SND_SOC_APQ8016_SBC=m
+CONFIG_SND_SOC_QCOM_QAIF=m
 CONFIG_SND_SOC_QDSP6_USB=m
 CONFIG_SND_SOC_MSM8996=m
 CONFIG_SND_SOC_SDM845=m

-- 
2.34.1

