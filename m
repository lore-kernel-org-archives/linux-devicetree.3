Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887527;
	b=1HohpXnnuyq/6WaBocV/oda/JLxAF1/X5pYR3v8FawW7eAvpCYdcVSaII8ynd/aDoeW5
	 1dHZH49hc47//sDbqSnRSf/yaDE1U+dq35koYU+2RudMd9CGiXKaFmPvTAsmwpxy2cV0j
	 pSJfXiAoKMp3mHuInoRTiwoEhPexu+4kWOPMaGfUUgbGssb3MfB0RfV92fSCpyflS7wae
	 k/mJzd14peX3PZx6nJtlIE5GZ4DTZWSp4wugFDnppX3tnQrmbHu14oIyt+vB4XKL8Dj8R
	 k4sHJEzwYPJMAIiaAVVMqYUd3fXp7ytMd/zDVDQ8dFRzRvagUPsBhHJT7iu4SAgfiKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887527;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ozXCkuG+qKEjFOuQKief1OF1OjwWHHNEIu2bifCd1uU=;
	b=zRHdmyA3/aoVGMVa6hX4PC1QuW1BnSyI1D01H/qw4EIFblLuVVqr2ZuWHx8TDacygdoU
	 TmmfL6ddBzDUeu5ALKCJxlVBntTklI6hy8uATQu0gKysrZPU0MbN+KItawRGE+x3aMon1
	 xMwryy68H/E5KCEbCW9I/ZzrA8ei2kAhEZctNS8qyy+IUl18mQF+lO6FFQC6gh5/RZdO5
	 v0z/jlbiG0jnO1qwie0homO9pOnzd/T90TuCiUUVLtJi8FnDqMIu45J78TzDYCppJFHvD
	 pZ2BMhWC0e4MD01N/EDi/3AFTtOLCBnlU320/QrAP2a7E4cFq0Z333d2TJxBgbAngVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gJnt8vVn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GCPeanww;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5D8606A323
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F5D8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gJnt8vVn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GCPeanww
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7OCug3749405
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:25:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ozXCkuG+qKEjFOuQKief1OF1OjwWHHNEIu2bifCd1uU=; b=gJnt8vVneV7XBBvk
	dUtcjKTzYku3UdId4WJFIOA7xj6RRqWQT1SaQegeTr7w7DeLqAFZae6Vb5Q/5Teq
	H/b+4np1KD8WAimoF5Jr57o09voAVCXNyPRJf/Ao0kraM1Q/W4cJrCpFB6B50FUO
	Wz4LDAM6z5bAQh9BYXcs4cnj6INo1gut0VRzrvAR5wHzswhfo43iWi2d+C7IwZlw
	dRZYnvLsYXseGKtwAgZkI4sTl6L91BjHwNgBfUrskU6h+wUouTPuyGriQV2vJAvn
	Iaz8QPJDehwh5u4aneXeio4oU9F4rjeDv0/mBO5eWPPJd5lqwGvCfc7ugyc/MEUB
	Y8Gdfw==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpg04a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:25:26 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67bec5d62ebso3129031d50.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 23:25:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796887525; cv=none;
        d=google.com; s=arc-20260327;
        b=H9PsYmYR9avSZQu8vkNR3YlVuaHc13AXhFhYj8hE28L6Mxb/ibNV73XnFlSa6lv03P
         htj6jb+N5kEjkJqgRDbz6g7DxBhnqiiVRUi/Cg+CI6RocWM50EeZQLUCXx/8RGTaFw5J
         v+6OrgzufFj4iqY29iTduQN0mNeHjn+450Q2mfhlHRpxJg1RreM92mGrRe2OQkeS9Srm
         42KZpXcXtAjSjTURMnb7TGZJOcrSTKDLXOSZ//5R+75E/wqUXM3NZKQzHOd+3e8xMW7s
         EKuRhtpxjbqwkqztoWZg3rH0i0qzcQc67r43Qo2KfG2aj8+540JNoHwaqsHi0xxDW3Sc
         ie9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ozXCkuG+qKEjFOuQKief1OF1OjwWHHNEIu2bifCd1uU=;
        fh=uGwmEgtxM0pMAF740QMFLRTO+m+zN0Mp75GcHPmscSQ=;
        b=ibWq3GDHU9ZTqGs0RlGUiA2hJSiokDx+PI4reRZFB/R1K7P9rjo7Uoq+Evo9fsY8s+
         4BQGx1UqIlFdV2Y/zPIVLwUDyX1L8hHbmJ5ks+2vSTGFovr+2fZrrONvpElF7LFAzRtG
         kEfXvszdDA4V00EI2KAg1EvAkquba1qUpkJF1GTLdcxde+ST3Z1fYFRBGEVAL78q2OxD
         dDFJI2XxxriiEEZHyIEywkw5VHs4F0rqmbcS6lv/9U1jX4skTQjntWCm7jzwg4f7CnSF
         Oq0hephm90G94YXMPQ6a+wHUTFgiZDQGhO4/km8+p8bzzZEiOBSWNVkLitMbx3983SnV
         GHkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796887525; x=1797492325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ozXCkuG+qKEjFOuQKief1OF1OjwWHHNEIu2bifCd1uU=;
        b=GCPeanwwGIal4pvKyUn6SROGqAFkXsyz67cd+LSQRIESAzOS4IeBDPNLUcpzNNhAvn
         m5v1uuBrqhw2qNggUcdU8vzd8VEXnS1hIbvRQ6pgBCOgwYdqkVDAlbclwhxi53GUU+iV
         LTWu95fx8V3DRXxGlFy5TSVk0WelvrtHTWwCNelyjlLp6D62gNfZ8b047Eaw1vm4S1pN
         6iGOowTQxdd6Ed9C++/lLUDJfKjMNnPMC6ODlLGORaiGBFvFphDhDH+XaXfEuS7Al00r
         M8cCzn6U3HtiMaTKJWeVlOwFGxR+WpgWkFBtN26TTd+V3DjhsVYK5SX0UjQi33zMVVF4
         aahA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887525; x=1797492325;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ozXCkuG+qKEjFOuQKief1OF1OjwWHHNEIu2bifCd1uU=;
        b=pdGaOn93n0Z685HihlHIBd7iOzcfSIEykv71b7nisacDUVKfauWlQktwEL3Xqm24nD
         C1G8I9+umWHSQubJ4vPQdC7sRCQHTj1FmdAL4y6BIeixf3pHx+TkDwCt/T5PFSt15jmL
         UWUbD6lz6GLmO18pcVNHlA/JMrq6bAh3dEAL93nRLqb+ArYPdjtviBQfQJmnBqfqg8ws
         IDvMkkUmRDcIpGWI4aFUdThUzq8wlIK+hrv+Qripl4D+VyegoY82L0IRYswV5kjWeBE1
         o9TxQxWQT9JrZBR8jmc4aCvdkgAPBHvHqg50owif5qLyrG3hhOah9Cj8Gi0VKj4/LaS+
         KvqQ==
X-Forwarded-Encrypted: i=1; AL+hErG0htjrQwuZz0d4KDgbseO2ovfuL2BV2mTCSitkIwTuoWL1AFTHQ13V9buoF3H1f/lYx7E0+LvibYpd@vger.kernel.org
X-Gm-Message-State: APuU4Z/alNctO5jxahqEEpFt6mn+hzvycQy32nlVx01DFtiOLpflX6dO
	w3VclrW9aESVrSWsT3OblK+zkO2auUTCLr1QNlM96/ZEKBKTxTsTCZJTuI8zkSzM/BXgKYTsBRC
	dni3oN8p7VzqHGMtXHShQ8DZGfWjGX9a8Q0h2nvO+IciQsEMrjKYxhrIq8Cx7jLN+afrFKUUWsy
	SY8vU2NhtJLqtiqh5apqLWVvh/JU5Xbw73QTU7WPI=
X-Gm-Gg: AZFdTZdRRHnvtP3TF7yXRgVTg+KlLb28Cw9UGHeOwWmBxB0tZ0trcqhbYMyTJbRRTrV
	lyGDsT4MTvT2Yru4SN9T6wsi90fXTrxP29gQt1XR7VnXFkWrva7a6RAOR6rZPiyXPsN4JJUzpUv
	S1jKPB3+dT7ZsAcGZIHJSJqE0vL7mx5VGNla430MhQ1ISJGXDACGy30Jg9kg==
X-Received: by 2002:a05:690e:13ce:b0:67c:199a:5553 with SMTP id 956f58d0204a3-6802dad9368mr2245699d50.37.1796887525546;
        Wed, 09 Dec 2026 23:25:25 -0800 (PST)
X-Received: by 2002:a05:690e:13ce:b0:67c:199a:5553 with SMTP id
 956f58d0204a3-6802dad9368mr2245694d50.37.1796887525110; Wed, 09 Dec 2026
 23:25:25 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
 <20261207-nvmem-byte-mask-for-split-macaddr-v6-4-a2598b14abbb@oss.qualcomm.com>
 <07d67253-5719-4a71-a199-7e053f25584c@kernel.org>
In-Reply-To: <07d67253-5719-4a71-a199-7e053f25584c@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:25:12 +0800
X-Gm-Features: Aa3M54qkROLFLVm7tin3Fa7QBxy2wP095rsCuv-SPzixSgafRykDpBYE6878U4k
Message-ID: <CAPTcHHRBwxiz+J-OchjrWaR-qdARMK-mp2dL6se2HPbNYig2Jw@mail.gmail.com>
Subject: Re: [PATCH v6 4/5] arm64: defconfig: Enable Qualcomm eFuse Ethernet
 MAC layout driver
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfX0A9TKtBHF92O
 uxYUOHv4PlW6FV1+vQnF+mJVBoJryCGwLyQnJlECPOQU+DFvMdBYx55uALUtrilqQ56tRtW1+cm
 o79NzuDzpNOwEJcjUakC3oMn+ybRT1GqbvTDwDiA0FJkRd5BdLIIpjzIXihYO73VU3Zk5MzzE9u
 NokgG6/WheeJGsQgKTo85f8YRrkphew0h15X3vXPhiDhIIqn4aKZsPtP8KB58h8N+c2luboYhOb
 W6JuajoPNnc0UBI6HA5OcbWhEC7dgdEUlPrKvwPfsZavKtkxLDJhRqGi9kPCvWfGYZVa4p22xlP
 HzpBeIJ87sBMVaFOAMz6NYTON2U9bq8baNAg3kaSw2u3h1tuXTzVxNol4oD1uLHpCp+VrZQjmuq
 7tIvLGsRv41is1QMh+sYrZmYeawDOgu7EhDnrD/LFkyGtLEHiWNd3mq8waCWPFdilgs/Y3qfNZ+
 seirnGxMi6aaE6PHNrg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfX9KaTrT1yhj/o
 Bajbu6ppKtiFedFRdI1rnKuasvqBzUL0LG7yna2wVTxbmabataQDZYg43TIKWNA+Cdnp3LnK7Cn
 O4jLjX0sI9wg1TOq8Po7Qef6LqRLCO8=
X-Proofpoint-ORIG-GUID: AZKrDdgrxn2zPXVn5bzkVFBsXj6-qQge
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1a53e6 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=ZIpAd3XEDRcYAsm21e8A:9
 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-GUID: AZKrDdgrxn2zPXVn5bzkVFBsXj6-qQge
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100029

On Wed, Dec 9, 2026 at 2:57=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.org=
> wrote:
>
> On 07/12/2026 11:58, Hongmei Xu wrote:
> > Nord SoC stores Ethernet MAC addresses in eFuse registers with a
> > non-contiguous byte layout (e.g. bytes 0-4 and byte 6). The eFuse
> > registers can be mapped as a QFPROM device and exposed as an NVMEM
> > device. Enable the NVMEM_LAYOUT_QCOM_ETH_MAC driver, which reads
> > the mapped eFuse regions and handles the non-contiguous byte layout,
> > where only selected bytes from the physical span are compacted into
> > the 6-byte MAC address. Without this driver, the Ethernet driver
> > cannot retrieve valid MAC addresses on Nord-based boards.
>
> SoC lacks Ethernet MAC, so this cannot be used by the SoC, thus still
> incorrect reason why do we need it in defconfig. Explain which upstream
> boards need it.
>
>
> Best regards,
> Krzysztof

Got your point. No existing upstream board need it as of now, it is
intended to be used by Qualcomm Nord (8797) SoC, but the etherent
nodes are not defined/enabled in nord.dtsi currently, (it will be
enabled later, we are working on it as well).
So this defconfig change should be raised together with or after the
ethernet node added to the nord.dtsi, is my understanding correct? If
yes, I can revert this change from this patch series for now, and add
it (like below) whenever ethernet is present:

ethernet0@0x1a000000 {
    .....
    nvmem-cells =3D <&eth0_mac>;
    nvmem-cell-names =3D "mac-address";
    .....
};

Best Regards,
Hongmei Xu
