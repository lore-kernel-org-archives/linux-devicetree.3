Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797342054;
	b=mEedr6g3FQMNoC9zfDeiEXNH4Ad73v52LYvGZd+ld4/vNbY8/41FgBnrgRJYQNM/7R0T
	 i68ToqkWICieGKYQQ2gAYkjSPOzbb8wAAK5mk/dFGOqMM2qtus3593IFhJFl5HS1mMK4Q
	 WV2Camvh4S+U7Xf7wOPSebXFLAQpXyDraUAjonzXnUa/rlZImaHAYeQAwtBSpmCcBXz8N
	 SZLDv2Za1RPNSZzbGgFrvQ7lS0JJOmH164PQQfgvxzYiRWkTRztxCxOKUlMKmbkIq5VgN
	 i2vRErdmg093Joig0MSMyDyAxJaGxfp1JA2oOP6SSVQKffhBZUKA6vajCu89oCijY4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342054;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=;
	b=t1jcRCjfeWcMqD9ibwXyuuJW6OrADJ630bck/s1yDw8dPdZBRLcBSeFRBoIWz/4UabZk
	 YLclbRqmQxn1BzkEma4k63zpGxq9p4jrXmm8SY/R92hbys2CvsshT69IwU+rhRTLH1Ivr
	 aeb40eQ8xfYB3FAGfaiI5IHbOhUzGD0o0st6f74QOzUuUff0ZXx5tz0mXxk90TyQN+h2y
	 209rmAwyGzZw1jNwp14OG2m9UQFtH6lQAor+n4ZdTUwjw1IeCsR3oCW3sEfPuFCZLp61E
	 3Bf24/rEu8iMF1vI2HtomPoRf6QtJMGy8K+uUEQdxV97sSCSJq0vrDQZ2QDYt9zcQDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JV2OMeoa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AoYhVP22;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FBA606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70FBA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JV2OMeoa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AoYhVP22
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ZXA1263478
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:40:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=; b=JV2OMeoaz1ic3q3z
	+G5vD06nAAhIbC25vmyAgqspnZhJxmJL1nRGggATh3GPArzXFaKIYQEuvk1oOp+L
	/p2ziluEmkswuW1I34u74FFB4IBALidA5q2M2IGt7Arn1aLnkILyZjuDxckZsZ+S
	fTJzlZTvljOn0euJslyNB2H4G5txQn0Hq1rUdC5JHjz5janMZT0F+U35yQZTO9+y
	ZbOoU1+svMwaLeQhU2wk9NUZtjZPQyrIO3LDlehhn1uW67G5qrmBrPZuDPMGV0xH
	9aPeR52a2niiOdg8+nnnDkUrmCs/wftaROr3bnuYI7Nlk+O4LUYJ9eBVyaNHBBOc
	KkDa2A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf32j4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:40:53 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so1178645a91.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:40:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797342053; cv=none;
        d=google.com; s=arc-20260327;
        b=Icne9Y77D0yk3sVRVpIaw2UMw8m6QyMgdixoVVu36zPXF7JpP6Ka+NHUpYpQ3/nnCs
         sIVXLxmSZnZFDHRtUeIVSRYUfH7WrvncYRjuMwRkj+aEj9KP/cC04OOQyr8X1YubQ043
         DQwr3NfcbQd9Rw27TBqKVjpWho3BB+dqmw3N3LAwmxD52V6is/6rJddBB9F4rWO2MF7H
         QYsO8yX2sy4/vGjFRvsx1zm14f6u4M4CZoFVbwc7AHQieT2gBJ3Pcb3mI8o8D1rsOVhg
         hw3bZBclgpu/C2Jl+FG6JJCyyOhwW6Y/9Bg7zkSEy9Ajvv1lEwODKyzzIkoMK5jF/GAo
         mJ7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=;
        fh=ErlO+/TdpkbH89p2jBJLpqa+/pj/RomWNNVRxa1QbMs=;
        b=GFtfx+N3jmib9ByoVUxvZA5ihk7v3E04YT4Q3bqMH35qv4EQ3wODyamxaLlw94bYE3
         ONvmhtCTyCi4t/ZDOKJQh0YB6q/7g2tGdWu0UlQwarqrwbp8zt03JPGHNOVJKO+7dx3e
         hvdOjN6fB7tvFZWjPJci5SVojCkEnmXBdEhz+ygLNqBsPXVCTnmmoaVbojIrQTQnu6WC
         0wVOHBm1TSNgM9iy1qbkzoEPk0pxNOv6X3lJuLASiU1HpV+ZoNvKAc4VRJMwPxrSldbf
         QPGLjF5rC4o5BboXpk5EOhsPp0zxG9RvMfI2G9vKCP9ryjJsVTgs5L+eY0WEe05jI9dS
         PQQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342053; x=1797946853; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=;
        b=AoYhVP22PzVtL3EhY8VO+3kpfIBrrOhoKMWJ2oe1pzZ4zNmXUIoxRG8c5Oior28Ob5
         SIp+JNXXJGrmHqo8iAGl4RUirWwosKPmbhUTkn6CPKm70y+0+EvZXEDrK2bv2NnMKEyM
         Swr5bnElFFJj+MpIy8hIwdGD7A/BaGO8MKM0TIrWD2tQlrm0c4yQtGluJiQ/r8TauZ4A
         gTs7mi/q001LCaBPJgZF4kYAl+tRlbXi6G20AbqsfYcUb04Z62kUwWv/KwWg1kIoey/Z
         xzTqpSGXVy86SCxGNlXs7/rFUnAJoxz6wQ28vzbgD7z1D7F7OcHzFFgPZxkgf3Zh7Ecz
         mzdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342053; x=1797946853;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=;
        b=fn1tYiD+gmFTv+h43b91MEfg5K4+EsY/ykdHodF4QkatrBDKHfwSLsK3Agfp+XMZtG
         3xDLv8NlLHtuJr4qt6EVAUWlbI1v4gd9mzZAnve01k4OpkD2yooaXpfsBV0lH9W9MCNC
         R+IWGtzxlnXWyaxe/up/V2t1WsezFLbR+NUa/hTVTfmLUaPgIWgL4jQyK1kX0Tp52q7Z
         DKCyCYKzll1XECnK3harjtgNjIiciPJf6oTPsyE0JP+ScwdR0b5gupVan2g4Gp/DWk1V
         sbGlVug7nQ9RvQ2MsRaHDG59LKiRJE6ho5PT7q4EUhIw36c8joxN3T/r4LRjKFpfCLN+
         VFJQ==
X-Forwarded-Encrypted: i=1; AL+hErGbEcqG6GjAhg6ET2cGYsDiXKlJBGZcWjlrQh4zwPc476Bng9Py7OQpCrfWdOfDQWsrFB7d/7EJSNli@vger.kernel.org
X-Gm-Message-State: AB4q+uGn6CPy3EweZapbme4yKhcAIo96O/6mrpmO2SnZLOFbEySoIEJE
	tZpzC579rqNN/5jAny5ZCAI9MaBh8t8nDTHe5BKrFkKXrwEXx6tB8ZsHEfPsoJtLX9RLK2pi/Zm
	+9WpmgWFLZe/WGsyB+hHp0CBhjTi6bVXgIVGTTaPBtXydTk1WM7zNB7teYgoiQ7TaakgChCGEn4
	Kf5d6XeyzhGqeVUN3D0n+u+rBhU0Ecx/JGLPvHrj8=
X-Gm-Gg: AZFdTZfRaiz28qD4XDvuO6B9f1+bNdLynGDKkStqrN9c9X2qc+C8rJlu+53EUAgeGcq
	OFVw0P2DtvcrqZad6DLadC3cRCS51JFf7X6xL+Fs1PgJlW4eCXg+ka7vDZ1k7iFe+FSVkg+/6t4
	qcWtsEGJJuEjvZDxTdgFQEvE2Pd5TJYPEls9Ofc/FzR1TgdmWBtfQDn3m+nm82SxIBFd+k
X-Received: by 2002:a17:90b:5630:b0:3b0:cc6f:1046 with SMTP id 98e67ed59e1d1-3b8ea03101dmr7576452a91.67.1797342053035;
        Tue, 15 Dec 2026 05:40:53 -0800 (PST)
X-Received: by 2002:a17:90b:5630:b0:3b0:cc6f:1046 with SMTP id
 98e67ed59e1d1-3b8ea03101dmr7576415a91.67.1797342052503; Tue, 15 Dec 2026
 05:40:52 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202103431.3727508-1-arthur@aheymans.xyz> <20261202103431.3727508-13-arthur@aheymans.xyz>
In-Reply-To: <20261202103431.3727508-13-arthur@aheymans.xyz>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:40:41 +0100
X-Gm-Features: Aa3M54qC0AatMh7Ya-OSRVbtw_lFed-rlst0Qmu11sdF_6cuZ7Kvw_fbum8dFR0
Message-ID: <CAPx+jO89M3-2B4pAgMk=_bw-AxMng_wCY0nh+Psh9qd=6T++3w@mail.gmail.com>
Subject: Re: [PATCH wireless-next v3 12/12] MAINTAINERS: add myself for the
 cw1200 driver
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Solomon Peachy <pizza@shaftnet.org>,
        Pablo Mazzini <pmazzini@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b214365 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=uilk29dTAAAA:8 a=VwQbUJbxAAAA:8
 a=GV6kHvvFCn8kwrshgGQA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=tNe2SI_PI4W87SiTwJ7E:22
X-Proofpoint-GUID: omrU-p684fxmDAqdaIDFi1YaLqy38AN3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX8xJDldMOf6A1
 DaYkslekbOnKd0qKrg9MDtBCACYCHxscXoF0uwsxF3h2gTus1V9I+DgJMgI7WTaaOTnZffVwl2R
 G/QpFx/uN4/Rmk0xq0ZR7mbaH7lk5qRcGPMkqC5JwGqh/lnuiYRcF5AtQNS7Y0gbiAfwIu0QV19
 +uKPRiAVtqTCn5ch92beuBZtAp6dX8WVd1f3YcAOhBBEycCQmpTvOpGP7wSAu/qolRV5pSEtteO
 F0bxfSXb2yrX8YR4uhWKAAI18xytPtGpCCWVzKLQp67XEAR5j9KRoRPDtQbseGjKYeV5pL4t7j9
 PEYmxyoROY3W+XJEnetEaK2uOCrIx93EslrTq5xnLJKvdbWKY0/xs/xUMhZJ13HW8QdV2P9JBCU
 MJw40anUPasMHmUyp4Cp16VwLuf9qwoohv3UsMVo854+mBhFjCayid5rtBKwePFFaZ3qSHP6CoY
 zK2ERGQZChu0ktUK4vQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfXxyjRISLzmkNS
 6wCNYKcD8x6DGLoAfmByAw/NVRbjrkXn9ZMu/Xoqy8tYo0zN+3bKweDCaK9hwR8cQaa3c1yRDyB
 fKzSUZ2YtEYAHYX+gGqgcI/OAcJD3Ng=
X-Proofpoint-ORIG-GUID: omrU-p684fxmDAqdaIDFi1YaLqy38AN3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150054

On Wed, Dec 2, 2026 at 11:35=E2=80=AFAM Arthur Heymans <arthur@aheymans.xyz=
> wrote:
>
> The driver has been orphaned. I am adding XR819 support to it and can
> look after fixes, so take it over as Odd Fixes.

That's nice to see!

>
> Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>

FWIW:
Acked-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
>  MAINTAINERS | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 6e7b5f6beba4..3ee6e717bfc2 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -7209,8 +7209,9 @@ S:        Maintained
>  F:     Documentation/process/cve.rst
>
>  CW1200 WLAN driver
> -S:     Orphan
> +M:     Arthur Heymans <arthur@aheymans.xyz>
>  L:     linux-wireless@vger.kernel.org
> +S:     Odd Fixes
>  F:     Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
>  F:     drivers/net/wireless/st/
>  F:     include/linux/platform_data/net-cw1200.h
> --
> 2.56.1
>
