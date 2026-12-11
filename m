Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994507;
	b=CO8PWX00UliH7/snenNR1g0kgys7RHi//AD7qFFYhDTxLueP5pJl9C1/0hX/OgVCHJrC
	 cGRVYicaqdRDSW1aJG9FtgOq9ATxso+yjoZdApWLTCwEVJZTIkAKpaoOjdXzkhOTs6dQZ
	 sgCyTN0tEDbJUCCdF/PJqAiY5sIBCg5ROALu0wUjCYGZyh3A8LEII+SzpWKetF7ZFHwrR
	 s1XuQKx0Cj1/pAiOCkt0iw1TbP4fcXcrA54Mgd0QfcpgowNn0B1bC5II4Jjfn+eyjoJed
	 G+hLo0yhITsgjSWuS+yTDK/yL7XjNMB0xFLDNrswS1DxRoRWxYgTYww1F0wRgNxiR2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OZaaOZ4vnPYDQPZuNHNjzTouyHV6Q2kA51pgluPWaa0=;
	b=p5NGfX1NmNyOvRWGTqlAcBA+CqHLp/ljb7fS8mZapj2CTurGWGjeY9avppBCjgWB077n
	 ZflnHAn6s2rVqMRdEFdJbdqHk676gLWmw1J5Q1OgyqYjKpo3Er2nIvTb5pSuTQnrV5Pcl
	 YLO3OTopEnkMz57zUeYfJnQ+pirsF+/4NI2wrsorbJs7wzBPv0wLKeAQmY9Ttypi/d6yE
	 VLNe2axPHmM80tvct85T+Skm9EaSIDxDchvDRDPQkr6PC9PMBZ6KAAZ3E3dE+oRHgTOsr
	 lSGwfcedXaxIT0S81QTRikuUbqngXxQJFP/BjCENBWwJZ4vEXCK223gJzoxjpFeYZZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pmC2OBMK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="iMZTg/kR";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C4A606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pmC2OBMK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iMZTg/kR
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p43B130741
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:08:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=OZaaOZ4vnPYDQPZuNHNjzTou
	yHV6Q2kA51pgluPWaa0=; b=pmC2OBMKQu8vFUXuKQn6FI4cTqKteYNYM1ZZuAqO
	gx+MVgYjavq0pQm7+aMc24xYIDxfx7eAnuby5H+WQVsS+K7NgS64f4SyyJNpNK6t
	gYznKTyl82XCfz5P+jhgiSzU0GG2bZSbuvA/FRo2jnwrtv1s2tCH9uAX3bQpyOOJ
	CS3uYFS2/Tk+Bb19Gv2mXbaB9QXI1eZ4AxK35vhLmBPeg8qFxppYIt/8y1itrAu6
	kImB8w+sZahxdZM5fwu4Ulo6wk+WcHfK6omq31lepbdANtA38Ubth2O+2MEUmjFG
	f6wzD9gUtahO2qiCzjcfoGzn+7QhJq6j3Q5xRDfERketaw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hc10-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:08:26 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2ef6a9f18so860335137.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994505; x=1797599305; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OZaaOZ4vnPYDQPZuNHNjzTouyHV6Q2kA51pgluPWaa0=;
        b=iMZTg/kRr1bk9OaS8qpEoQ7zdawlal6S0NfKF1OaFLtOk3xSt2SBcZf/8W9CqvXIJD
         oIvax0ts/RPaqG/XzogxCJGv0ESRHvWt3bc/SZam53YoYkLPO3T9bM8yXpI9nTxYlo07
         R3rX2D9Dhf3jHPld+GaUHp44OnUeZnmrWW+VHdwxgkoF48bAJRcHYPFfw69E08W9q83F
         wJtzMq0MFsSTjKaqC2mQ2DZD5tvWef65+KP47DODpi5/L6dmsOvR/untfr2QJIke0pff
         m7gXyOOPQXrcnahIzeyzQNpKteBh2cJlTzWA0MIXUoNZ+7LN5l5FzoVTcV5Db/srWLpE
         335Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994505; x=1797599305;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OZaaOZ4vnPYDQPZuNHNjzTouyHV6Q2kA51pgluPWaa0=;
        b=X3+yZFLzFpR4gLpFBr1rtnK0zgkPW8N+I6JT5PH0n7hh3jqwGmR2DJL2JphRmLcLE0
         AKAiYn+SsV/ZNmDRKcJuRSG+8ws8rbdKwXXSgJdImvGu6vVKbwoiYL4dOeaWietm7zKn
         L5cmHx4wnD7amM11dnV/f9/gPODb7Pg16uYpyUwzV0C+Z+Qd3DuNAQedUE9so8DiGFid
         ZuAkvPfRQl3SwZyHeRdbRiLzlhOKSsWy8gGxf37GHjrCrHhpVvdE4a3Kz0bxTdI6hHVJ
         0w/DHvUxAdjSLqnXmJJcWRPL1ygkYOEdQ6vOCN73yPpiz25vOUdpC/9jGa822hloAYbs
         4EPQ==
X-Forwarded-Encrypted: i=1; AL+hErE8R+uwcwDQsdB3J7l/sjefQdst6kMUisQSXqME9SsVEzlleFATQhmmA4TRaHh2aX481UjbiqHEDrcS@vger.kernel.org
X-Gm-Message-State: AB4q+uHziwC5qdfIsUM1qqxfWy3lyQG1stZeBTVKW4tjzgS7k7Gvt3Yl
	tHp9RteBWIJBG+MyR8VuYx8luDqMMX/4VynwWIVrlcK+mZyJuMN04dXGDLSpESsgKpVWh0dvjhY
	7UCSZkiIA4iPnV806E/3zVl7MfxkNXmsoceHPPUfR3d6GzzHgTL6TQYL57bar4Vbl
X-Gm-Gg: AZFdTZdLGVyTPVexUawWztIWUc9YMqFQVtzqTUw2FJuiWWiyyJxzI3ZJozCAZWq9Lb1
	iqFWfC+7Jfnh/gy0MLZ1sQ7w4XJQd09r/vhBtExtM/fpr+OB/M2duS3Tbi5moKDX18wPH3f49jE
	OU54UXLTEHz+viilkFuHluyosZfRuWgq4NO+lShxGEL7c8VLLTy+xI62Ux0Ksu5iPdEU99buTm1
	Xfuzr0cQU8iLEDWVK1QRCEu6VRsBF1fgeEWAy4rREMGcSuCRuydaWnhgbgH3txIfg5rfyfalElK
	8yndqdplJnUc5CYYIq2fRZG+cPAm1wsW9XLjlhXAlto5vIJxA/HdRBP3HIGTiBNK675VZGdfwU7
	CyZJHLTJDymgaWSGYIoNx4RlLurTdERxAeXoZFa3VipATOYjQ15dxbuzUwkCFriPRTg/N+knpbg
	==
X-Received: by 2002:a05:6102:1628:b0:7db:177e:825f with SMTP id ada2fe7eead31-7db72d91e3amr1973606137.3.1796994504881;
        Fri, 11 Dec 2026 05:08:24 -0800 (PST)
X-Received: by 2002:a05:6102:1628:b0:7db:177e:825f with SMTP id ada2fe7eead31-7db72d91e3amr1973578137.3.1796994504259;
        Fri, 11 Dec 2026 05:08:24 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee118sm4853629f8f.8.2026.12.11.05.08.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:08:23 -0800 (PST)
Date: Fri, 11 Dec 2026 15:08:22 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: david@ixit.cz
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm845: DP output must have
 sound-dai-cells property
Message-ID: <ssetah476mj6vjm53odp7foduawtjb5jf427lxkwmd5j2cabkj@smj3s5kgdl7y>
References: <20261209-sdm845-sound-dai-cells-v1-1-10b05e531979@ixit.cz>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-sdm845-sound-dai-cells-v1-1-10b05e531979@ixit.cz>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfXwiriPeOxoxoq
 hjF95u/Hce3+26CWPfD1oGyqXfbbFYUksX2wNWgFcIQ5zKJ1RX5tDFditU8Okf6TaVWxOOcPIhy
 l+qQj95Tzww2RdwQZMcRrRwzFV2IwN3bB/614zSllKMKqwo3HPGUXdWwIviAzlXT2sO7vjAyfJb
 pyxJW+WlnY/SKNSb0uJ0ClGGl4AcI2pPTm+Klan7P86ZDVxdlX8Ir/dosfMDhlJuTGvYtqzcoaT
 /ZlGwAnVCQIlOoO3aIZt5+yM0ElyXLTzaVyqkI1Cve+U8EWOZAtUf/wbPoli59qWl3C7tjzMInN
 n30aTI7IAUAzcUqF1BB9q0yNuJ00hqQhc+DZVFwrAOiCU2qE08+rqMUA1ObsMCO8WP9cJEx6EAr
 n42dxFHnJG27/WW95KXXh48mb50acYQWlCw9YrnG1ZNS4OM57aMXFzfYgZG3Lp8k8DbbssMpxXB
 u5PUMrukGphbDqP+3fQ==
X-Proofpoint-ORIG-GUID: ekdcFRvPx0D3fFxOC9MzMRnfX4C254F6
X-Proofpoint-GUID: ekdcFRvPx0D3fFxOC9MzMRnfX4C254F6
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bf5ca cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mEtLixGp2UKio7_-EUUA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX92pjGZu0K6g+
 qMKiS91KGh90J8JNW9YsQRSDdrsTOCqP5uM1esVNzV7mBVgqCgR03xicfIN0m4HSepgYMbvRftT
 70mWWf/bBPpi2D50wN9ZmK9I7H8fWvo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110052

On 26-12-09 22:40:53, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> As documentation says, every DP output (excluding eDP) has audio output,
> thus must have #sound-dai-cells property
> 
> Cc: stable@vger.kernel.org
> Fixes: eaac4e55a6f4 ("arm64: dts: qcom: sdm845: add displayport node")
> Signed-off-by: David Heidelberg <david@ixit.cz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
