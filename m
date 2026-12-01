Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136182;
	b=VoLLN3XWhRUPn0WI0cxE49EWglHS3DtcgHanUTfJLUfrCxYDuQhHLkVYhJRv5oo+AAmr
	 BKobpInKZleCLz3TZqLrOPM4iQR6sDe66UiJdzLsIoCcK79YdYrh6RECqS6+6czyqnau3
	 lX9FHPaZ7z1KEsXdn1rcincTxJHt6rLKWfBxapP5ZClM6IDhtxAZj7FaYFvGCHR6kzsQL
	 qKdAKQZRGKeej7ej8gepH/XBf24qh6twSyGQCL6AsCR3BuwRRXOSVBPr9WiKRvBoGYYKk
	 c/x1s6+72ewdprcfrCo6PHo1lxWrz0zrn92yWQ6eo+4AeoNw8nk0jIp8eFZVi11gdMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5+fJ6IZWI3qlmvBsh++Z4N4GKKeK14biWW7+pxtRP8Y=;
	b=duiqoi8rnGIRll9GI4V9zdWxMxuPuUKbmBtutI93nEXTvUNblyuscUrxskxMQcAH3G0D
	 lNzMa+EuBWwjFS3HSiXk/pAmhWRvn9fBdJgzIFIqQUlZHn4/X0jMmZDyEqxlHm+Ap6F4F
	 5VXT+fzu/JJ3nYe6fTNj4w/CuBml2jw/7WsrZjPnKWSQMvQLB5PPpRjGkmsmcMva/eA7k
	 LCb3uYY4fFIBvvLmt5KNMAqgTC1mZ7LXx6q1fQQQwHZkNX/n/AOqAegVH0xBOutQIqK0N
	 QXkSc5nZmYhErL1BJkirBNTHgtTdpmWwdhAwE+K6tRx+o0QDUO+U/ietbouLFRzvOZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YaH64zhl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHA8an8K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A16606A331
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 14:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A16606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YaH64zhl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHA8an8K
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D3hpA3377849
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 14:43:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5+fJ6IZWI3qlmvBsh++Z4N4GKKeK14biWW7+pxtRP8Y=; b=YaH64zhlaZ5L1VBZ
	2N8bjWIIkoaZx0J5tIHY2CZGIZP2NGKMOSs8e/cWquawLyLbuZvec1eyshnQC6II
	apxA5xKH1+W0fN1fQFzJBTrir36nJRLmiV3Kd2D3w2Xjg0DHxeJLU2SUEI3AO6is
	2ERTsGiqZyVjyiQZAJDS5gDIIslX3OvB8Ch8NyP+5Vk0IVYgR8KmKVItcCCyAhQ0
	To8ZyBDG1c/Gc3gdNmwYzQNdj9LAJNjtZDJPcPOxrM2JTwImxmCV/9R8bhmCo6N2
	jfvndiV5+1ZFEo1ndNKEOaPFXXg8/sXPOeDhwbAIDVboSeJCYbwrEpVrZ/apWmJS
	lrOtuQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1hm8d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 14:43:01 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d659d9d106so456391137.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796136175; x=1796740975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5+fJ6IZWI3qlmvBsh++Z4N4GKKeK14biWW7+pxtRP8Y=;
        b=QHA8an8KlpfaN1qZF0WZir6CC3fCAFWVQaKOpeGJGe6/uRhOx/WM2A1JzfCh5zrk4c
         /6p7kLKisTlxKoWWoxX7tTKx/LELKZMplbdtPF1M8gIetIDogkDqLfV/M9UV8iifIHFK
         MWbyi+rSaDSCX3Hclp3AOttpES51XeuDHJLbziRXBmQsBxVbK6+/6m8P+5SwpOGQxlbU
         zWTQ+POxaOpL4Q8JP/V06EbFLJY4iAOlnNW6yqWx/6AkagvvUDcJaJjsEGwHMXAPakNQ
         +r0QMjDNA2/zBIZsH5F026JqUBLCzKlY93xtKs1FkNZqWRV9liv8ZyIn3eOD+ntwQ+qs
         eNHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136175; x=1796740975;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5+fJ6IZWI3qlmvBsh++Z4N4GKKeK14biWW7+pxtRP8Y=;
        b=JelXp6WOxjD2yEKnjZUS+P0luK6VRVqQO5Kg3klY+497faxil4nrC+p6+SnEudYaRx
         nAflaHOpnm5fEIoG2YBEkhS+ZAX9DxsiGTXYD/bqjW0zVwBjvZebAYDaNfeigFzW5k8g
         Uz2Ee3F2P+CWTimskS6lR1Zt3giL1GJK45N73hjfV7TZDNs6lwSyapZHygNQtt/mFWcc
         IYnJ9vSfF9Cj6fmnEcHTshCBJwOsqov0wKLN3zeQ5YRMK4+2lCqnx1PRx7q/MMOrF3qr
         mgCgzHd6NYBNAdP0fOrG4q+65l1gHDFoATTmiaEsx4+s59jcTPbFZJBgAWqOQxtA2sN+
         jo1A==
X-Forwarded-Encrypted: i=1; AL+hErH/+25asuXJkHEUb8+M/hS05lvA4iYxWNbpEIafEUyh/zyP648is9hWGQKaB9SbMbwpTkv9V8uiYRSv@vger.kernel.org
X-Gm-Message-State: APuU4Z8EfXPHeDl+E5+9ychNkiEBu2YpEka/kEDKwa/BfQ2Di0ZLkS4L
	ndxTF7GXReR7FZH1wk1r8nf3ABvR7+lgpmAhwjZ2jwTsWXPffV2ViX70ilv2kTXTXjUvtXj0kQd
	cCGHKBUOaV/7szK/A0QArxIuWvd01aKTB4jHM9gULtqDCzapK8rFUFEcfrjShOdHRBR+0ZC9z
X-Gm-Gg: AZFdTZeMsKO0GzSPDTw3BWz4R9LhRvyIwbQrqx97BUUz7M6G19XqQ/ti3ht6axq38ue
	4XoQly+sQ2Uh6VR7y5bBLty3LwNRZUamq5i8OStFsjldOletCLVstZTWiRGHQM0NCJwb1Mq7glV
	qL/lIe2b2+w6uEEt/B/TXL3Y6NTPS118NiylbM4NbHcsUMVCgoRlceuzU8KUIHjOAnnJLRXDv8h
	DiLBTTadBs8CIY7ZI5UoQhgc4MhBDbs3U5E3XK+gN3NpygPmrVnPdT7xXbQf9huWq5NhBZRGrpe
	wgfTPgk4t7Ftio0IVzNI7jap2JUAiBalx4zi0kIfqBmdeDv6BZSRykOb9fo+uHWauU9+zGrqHE5
	RYqx003vtA8RlHDanIf11NsfDamvkFpfXJtlUVwEd4eMcoxUEZlUK8eTAkwObjwk1f+Ykgg==
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr29419495e0c.3.1796136175428;
        Tue, 01 Dec 2026 06:42:55 -0800 (PST)
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr29419438e0c.3.1796136174884;
        Tue, 01 Dec 2026 06:42:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1256769466b.53.2026.12.01.06.42.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:42:54 -0800 (PST)
Message-ID: <681a27ed-049e-4cf5-8849-f58b65847350@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:42:52 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] arm64: dts: qcom: x1-hp-omnibook-x14: Power the DMICs
 from MIC BIAS1
To: birk.skyum@pm.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
 <20261201-qcom-x1-laptop-audio-v1-1-d0b2b8b3a38d@pm.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-qcom-x1-laptop-audio-v1-1-d0b2b8b3a38d@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: P-n-xeguMxpL_KKDJAHRaBliiONI2ofS
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0edcf5 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=4D2lhHKJ74nvPxsrDXIA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfXz9vRfvTnnvWp
 cIPzJ24tz2ATf8bxaGN3djbT1Vx0SeHzlCt4NzTR7SQuUW9389uGEX4e+9QVKvgZEiJgLQ50mxJ
 c3wVF2fCQpUH1PPnUXlpgIy+YNIxhoo=
X-Proofpoint-GUID: P-n-xeguMxpL_KKDJAHRaBliiONI2ofS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfXw2EdIjlO8lRm
 ZibsTFErNXrzNgmw27PVQFKAPhtwnW42jkd8HLLcPlvVnpnQACtVp8QcLpLRFrZ6u7InnApypxK
 QmFf69vxrxZo3uNOyIUX9Z8Mij7XvYjYlKz8bNfMK2n5xRcZ+tVJjK+x0mnNKGhWH1et7uoOGfH
 5iYYdzyLFv6E0ODHoZhDBzslk2SIpnhE7nWufxYxrWVO7WbjRvF2G8IFTE/OIUFI5Hrofj9BaAb
 AGZVQSBprbvq5rNPHMOTa87jXzs49YB7qQDgtaAlPLr0jC8gqVqugNCBPrdALf5gUzIDtW+oikr
 1maDcwHmkRknV4cJiQ6n0D1K6eI5kTHoqILpXKjo+oCtXPiJuyOnHdmmn4Ys/wkdLxgH5l2m42g
 ndSN0aiMBMqEfgluQDFmXOjx/WC/mFbFnTAXGnIDllOjGwwp5a7FMhEAw0NaVNpGniYS5m1jfe7
 iZXQ7o6NZu1u5hg8L8Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010058

On 12/1/26 12:36 PM, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> The OmniBook X 14's two internal microphones are on VA DMIC0 and
> DMIC1 and are powered by the WCD938x's MIC BIAS1, but the tree routes
> DMIC0/1 to MIC BIAS3, as the CRD's does. DAPM then turns on the wrong
> bias when the microphones are captured, so they stay unpowered and
> record digital silence.
> 
> Route VA DMIC0 and DMIC1 to MIC BIAS1 and VA MIC BIAS1. With this, the
> microphones record speech through the laptop's UCM profile with no
> workaround, and MIC BIAS3 stays off.
> 
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
