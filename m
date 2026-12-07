Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638815;
	b=TaUXOgIL0ljC8fmS/83ACEVBYRGvmYcPztKXSdvsiCLf0M+jVxyMUf0SftLq/JIjp7+k
	 xAy2pIm7EW59sMB4HKxhis+Jq5LMzqwSgHIx8p9HIZHqM1gU3bw6f2xuF2w4TjnX3pWwz
	 hmKuc0sP6OO5XD1VG7Pg3PjZwcxUIeczwUYUnRbe5EE7pA8aJXWtlBx2Eh75JlZs3c8j1
	 V0bTbgQZM2bAX/nq2yEBqtPvu+47GYUvfwIDxxYy2s/IDyVoxbxzCrM/m1VGATbzzDWbg
	 JZVj9+47hlICPqj2cYHUoWqYM2xR5ZAbFCWP8sq+M7tpvnI0mQ6+pce+aCT8gipMBRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638815;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aDDPh+P5OJSyY//JcIvl8ATNq3MvStQY/Eu06WlwA14=;
	b=xi8Jp0OqZZvxJm9CyCwGsOzT/Rkx4UyJrvDfdAyZJlxsVitXGeCSbPbALjKiGFs3YWD7
	 lmo0R4lN1R6F6e/LhwSJ9shqPh/0t4zD0AHQBBLHRHckm3D24AGI2xL718cSTty/lmRqn
	 FGR5ozjNvJ3BYTMfdjGiaXUmkycB+bp/Zd90/sOHABfk6L5u7wEzsoLgCVkNg9t8Jx51F
	 TViT8z6VMq5RhuMQQm+59JYu2MP2Yv36lrVOoivWKt/mssmIrTkWBKWAb8XBeGuXoPujl
	 KFogJjPiBXGde7fo+kXGSFlLJ2gwvjUatPmFfnYUgP+Ms/TrYIKq9C5h/e1jXLlgHsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNrPq4Hb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLsQUJzB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC01A606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC01A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNrPq4Hb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLsQUJzB
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jtBk2933016
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:20:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aDDPh+P5OJSyY//JcIvl8ATNq3MvStQY/Eu06WlwA14=; b=mNrPq4HbCoYpwvxN
	jPQC6+nw1LLuWNytxeAx1RL+NbwdoCIx4sqTKdtDcIMXabRMUH/lnZMM3N6IVNuc
	1scwGXyPhxG4eykPf6VWLpDyQmdzZHm2oY/yZAiTeqYwr4v64JAHMpsIDfAEpKr1
	zkZqy8MvJWdbSF2zYkeb13k6+E+oBAaqGuoJ+4c6AZOHI1l8eTg84YzvbU6Dmjcc
	ldDwDV0bHEaITRwLlrJ1S6VesJMue1njhLv15AR850xdilwXZA8J8kCT7vvGX1QK
	a2ERap/5d0VTUlbIU1/rBW0kCiGc+azZUPxkBgqGTMWoqfCuLjGLPl1jsCZlIhxQ
	lyprMg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc71dy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:20:13 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9806e283b0eso2333914241.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796638813; x=1797243613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aDDPh+P5OJSyY//JcIvl8ATNq3MvStQY/Eu06WlwA14=;
        b=BLsQUJzBsZtJiVlN2iBokoaLSWprGGy5andnYAdDwXikwa4ogpskCrdJhwAS9gaNdG
         kE8ptuEFEOToVpovqXyh/I3hPNJuYwxs0GYO4L53f9sM+sm7TzFnOLIQMFdE9z4suF8j
         ZVn6rG2xWt8MAx9pDSIKybsiUeQ2xqAjFF64Wh3k8KLyMe+risry7fMr7n2TaZrPC+nv
         HOLNzTE+w29gnIRdfZ7lFjQ0nxHAHg7nAXKdYYLOV6oIt8dtDyeA3zAmLRaPPuDJl4Ps
         ACimN9bHNtsdJ/6HG3WFNUU373Y1RHBVBhsvYl/0LsIODNNZqncPGU37wQOIa42PADip
         dzFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638813; x=1797243613;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDDPh+P5OJSyY//JcIvl8ATNq3MvStQY/Eu06WlwA14=;
        b=nearz+SbYjU5df6HEyrO9UWSIlnHbD6rq9pX1Gc3Y8PPt546L7ehQlCnvqjUwMHb9x
         GbXopawu8e+2M3BJ5QnsTF+bvoLg8iqaK1ebuVavmvpXuj6HB/zAOG1IWuMVlT2ugKdI
         dggK8N8V5mCv7F5WzpCocTUrVOFabE5xLLUmhNy/ubwRL4YXZl2eogP/eMsKCTY+CAZm
         b5/fMCX7OK/HcaKc/UeP1e1gwX8kjxT3ROKn7SrmC9dBp/o2Tqsj8VmtMbdrk0vP3fxW
         JvmhO296oqnr8kavNhENTbe7EsZPSOLI4x1ZyI/FLtVOEHxJD1MGcDVCI9ka0LL0blOV
         bQhg==
X-Forwarded-Encrypted: i=1; AL+hErFRWxp1/vqlKNXkPB0yPfIEOrIXE00pOuUPkQLO1ZIE7jpmSwA5Z9xY/1mcc7ZQnMwAX/A3+ht0PvR0@vger.kernel.org
X-Gm-Message-State: AB4q+uH94eGcyX1r7qUgQf05sUYNKdAm//i/zsbiMnhULHUTLu5bhJG8
	gFxglxF8DtL0A9/NNFAGvgzSNbeiPUSq6yM/Bi0QjY9eago+SprQey0dh7UIlyeucxB3VUPsw4r
	uAFMsS2SUf9jeMuW4ufnWQmgwc+ggg5febat4kMBSt5yHBh7P32crShIUGbMX9sbS
X-Gm-Gg: AZFdTZehVRTpOBeIx1+91I7QKMifAGuaaFQldCR/7TLDT8Jvu7RjAF74QjRKONlTJ/s
	UpIvMqBGyMfvZTObg+KBMM0vMmzkgTF+GYS+QBjDOJlxlk67EYB8WGBK+TBGUEXjXno0xKfYBKD
	C0Dkd4ob7p0mxwkNYOhyQdA0J9IC2SDiG66Tef5MvUmI3S1W1RQrqjNhJZOCEJt2IETm+oTrtmM
	t77MmG8w7DAVaDjQHowTI++KfkwaYycVLbbpeATIC4x02Kk72sJX/qXj9Vn7ZT7zaoh8NYvLCZV
	XMuUvl4WG27txMb/0COwqhsV5AFTnrtj16mmrFksGtB79ZD996/PF9fZjQ1JJj2cMyjEtrMvUwC
	lRiVwfe5siA2QCf7GZ2ne6b/QDyXmZpGk2Oh9nA9Uf1Tu4SrcY8VHdrva4HTcwf0q8Fa8D8j90j
	pY
X-Received: by 2002:a67:ff8f:0:b0:7db:d7c:d5d0 with SMTP id ada2fe7eead31-7db0d7cd8fcmr3179326137.5.1796638813007;
        Mon, 07 Dec 2026 02:20:13 -0800 (PST)
X-Received: by 2002:a67:ff8f:0:b0:7db:d7c:d5d0 with SMTP id ada2fe7eead31-7db0d7cd8fcmr3179302137.5.1796638812511;
        Mon, 07 Dec 2026 02:20:12 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm24139432f8f.37.2026.12.07.02.20.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:20:11 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Suraj Sonawane <surajsonawane0215@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] pinctrl: qcom: sc7280-lpass-lpi: add ext_mclk1_c
Date: Mon,  7 Dec 2026 11:20:08 +0100
Message-ID: <179663880693.34910.4697438194559043897.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261122173449.21009-1-surajsonawane0215@gmail.com>
References: <20261122173449.21009-1-surajsonawane0215@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfXy3x85FJIulIx
 oasn+kyqLh94KU1Ce4ONK0hIXQv/BsnY9OgwFtS65GSvPZW0cmU0oH17/ZAVwOQdJ8YJVHFsHRn
 C/gxS6sYCvvWzrTQvVuGPC5VPM9J5kY=
X-Proofpoint-ORIG-GUID: _p8A7zEh2CabKiVOcwtRcyJ9Z-Zs_2I5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX5rfitQxx1eFU
 X6p4k3SpX1Murcj7zCvZWBDkBFYb0aSY/8pML/Mqc+g1pg215kkX02j1acf9+bg5lNPpC0PAs/E
 3NXZvLLBO1mh1EQ1YsbYy7PmraunUTi0mAnHoMN1f+IsvuHHBs+/2/lvUlDEeamBBDsYZzOf0oy
 tMsyKV+JlG+pfy5P15orJoxvd/gq0quK74FGNMxuLsDfWQnwg+lA1XFYi2VHn5KKvdkYZZrrhg2
 oaT8SGFA01yI8uj0t6LtuCizBgHNhFTeKWxQO4m1r9g5qh67gO4li21Dao2SeLPOD1xooPr2HCa
 +tXH18syQCRUocMODSwMWz4qCuJ1kOp/6zCd3rsVsPe8S53dS8Y6ORlGLnQjofJ2agHxw8pu0py
 GXk7tuxDna3LLvgRLdUWHkPBs1fiMTMKiwcz8qhJIv/tZJ9uZ+kUqBbJbT/Cf/A9Bedjq70z44m
 Sj8jV65327YQxuKe0CA==
X-Proofpoint-GUID: _p8A7zEh2CabKiVOcwtRcyJ9Z-Zs_2I5
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b16885d cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=iw4zmT4IdOFuk6adJDMA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030


On Sun, 22 Nov 2026 23:04:47 +0530, Suraj Sonawane wrote:
> SC7280 LPASS LPI gpio5 can mux EXT_MCLK1_C, but the function slot was
> unnamed and the binding did not allow it. Name the slot and allow
> ext_mclk1_c in the DT schema.
> 
> Changes in v3:
> - Fix commit message: do not claim existing SC7280 driver ABI.
>   The driver patch adds ext_mclk1_c; the binding allows it.
> - No change to the code diffs.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: pinctrl: qcom,sc7280-lpass-lpi: add ext_mclk1_c
      https://git.kernel.org/brgl/c/b82479f15f0d29e0f8381d53aa845a15904a775d
[2/2] pinctrl: qcom: sc7280-lpass-lpi: add ext_mclk1_c function
      https://git.kernel.org/brgl/c/d014db22a214edfa8bac62b8783fd3c813ca4649

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
