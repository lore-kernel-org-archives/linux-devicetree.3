Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119328;
	b=PVg/AmPJNUIDurG1kSN1B39OJVDL5JvX9HKoMbKHb3eQ5kAKUWFiPIFLdxQaT5ijV2RH
	 pE02Mmvap7fiuCaMEmbaQ6hS9iFAYy7CrgdhvBdix+3+Srzb97NwCNZ3gOR2fAXL3pjD/
	 2LCVX0us3oEmXbu9WtOutFs0oXUovr6xeZZZQbBfqrcu3Rjc+QBIOF0rrjxMT/JFZNo+d
	 9qUSOpYztjhiPxBdzP4ldLww7Mst03JbC6NjqRqTAjcJvt1stH+DPaYXcxGWv4gs1yWVR
	 fdD8FCzjgmgDd4VOqIY5xwjahcrBZjVjuzVby3IGfgcYNcvNlVU3YsphLi620I5ZBBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119328;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xtl0dexmjfIZw7nj7uA5tvGjjUSxQ20Bzi4NREtSAmk=;
	b=gB7cu3cMxoKbMk5yqbjovqAGrBc3pq8r8z3pn3sJYJQ/KoeobKnnDxe9l0MEeH4pPieC
	 nPTLKpKm2Edr4Wq9CNobtzaJQZGxBLgduIBVyYdUz+qv4BHSU9LlhAbvwlJ6K1yt+c5jd
	 yMFsvN8dafeKjt6YKzLszjwiIGJSrITOBjGS0ny0DxhyT7nvxwN4YJ7HR4yqEkCBzquYk
	 GqHUEg1xn9KPSpAhRhJ8Vtk1PSmKD0hPbqWRUvvAFGIfPO03e+2Kz1Q9aZynIsiByJ9jT
	 tcQgfkMQLvQHinr/JO4FlWfGjjFlnOe7kkk3XYTfaUsUz6Giz1tgIprh90C6hufVayw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bSiiIBQb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KPGev1wC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87864606A325
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 10:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87864606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bSiiIBQb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KPGev1wC
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16nYMi1232552
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 10:02:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xtl0dexmjfIZw7nj7uA5tvGjjUSxQ20Bzi4NREtSAmk=; b=bSiiIBQbEOxmDQ0b
	mmuJ3UmnFSIt8bcNJJijFi2+s3p1WRnZyp44gVnSXFsfei5RWO1fG/GepctOh4RI
	fuhs72k2jtsXAXnKIaGd9Bbp3x8wO/4lbCtHLzVSnWJxNh5xZFnUNcnryJ+EV7iR
	UylQWArVcaRMUG9i4tPyn39pRXINJPzFTpeyE7wNumaFqOfwsPj2+GkC44caQCYP
	Dz5ycqSpwXWPFBr+tFf6dQdcOFF1RCts4ru1jiXpIW+AAC8YStDyrxqfn2JGLEcQ
	XOHNmNPdf2wFCJ/kCCMnZEGOYBl0ckGZK7SeIVn5DKmslBLAZ1hj788NYuvARToZ
	D3erBg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadgtf0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 10:02:06 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04004edf1so73491535ad.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 02:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119324; x=1796724124; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xtl0dexmjfIZw7nj7uA5tvGjjUSxQ20Bzi4NREtSAmk=;
        b=KPGev1wCpIrhHyouwvBfpCuvwshJPm9J7HUKn0pcQc3bMP/V9piNc7jPROdfUi/J9o
         5nXC3ZpoLubTmoHRtj90sRMyx7y72nwFDOx+z7jwwbnBZOryGvyRZ7IAt022W5dJWG9Q
         5B/2vkVTfnqBOzQZCb+piYbD03h8hO7pP2AoKisroU+dYHOzL4iVN2t5eKZgW0VjHJvv
         JUNHbcOSQyyGETmAvXKGVSmu7mMNs35K0qxBdVEUnHUgNapeMhPxBLn3z3yfFf33m10+
         63Sy6vV8/sli+D69v49Y60IoiJ3iriA8ibmzJXS0nA3AlTKJ4h7smTVpYqKHfAsLYgrp
         aQow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119324; x=1796724124;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xtl0dexmjfIZw7nj7uA5tvGjjUSxQ20Bzi4NREtSAmk=;
        b=IOmSCYIX2Pn6V7gE6FId3l7SGxO7h3NeprsxEg5gAstnWe91hvYtBuXV+GM1RnHgXt
         aIWa6MTPoKzlgg4aV+8UyMHGk2pDqX9rh7n6v8ryI/ue51+9u0ZE0wNKC2Qq8snfZATa
         9Om0gWAD2EuDQM+YVplxjinjfTyLK1TiTPWA9RpNAl4PoIhlHir8wogx6YZ8MA32IT8p
         LRrjqN6qsLjP66+HwXWsvIzsDYJuHtdSTYS/zOJw42ICGNukVI2wwN48O5rysv0NrbkB
         myFJeUHyUaRkL6hVo+B5xcq0lGWYwcuStPR9Hrw+GAJg2mYn6PIUEZvdRGqrw17bVcA2
         XvtA==
X-Forwarded-Encrypted: i=1; AL+hErGo/962AGMBPvb6M2Puthnhda3B3TkVUdfKiY8KugVDsTCUZHhAOOnBW1jOOg+OnLACLNnH80A1it6g@vger.kernel.org
X-Gm-Message-State: APuU4Z8jb8fMHcommhY2Z7lEaTSrh0bLDkVVChcyIgrCsP7kx6GFNewd
	FfPZk104EqrWayXoQbajfmMb7nzu+Gk4V+yibx52VqTnkB6kEjBp6SHSf5RUskr1NOekO0B920l
	GbTYGK6GXXklKf6enkOMBKKO+CgvsqNcyi8wbrPeJJD3/qDzbRIa3ZmS0SkVFgp46
X-Gm-Gg: AZFdTZcvZhaFuZjG9wOtomDvlFzKA0fpV9dm4nxGKYKnZ7NGssvgkliMJy1YLzBMCiR
	6L7JsQwZHN4pb0fgasUcpZb3zIVAmF5dQ/iV20ILRmMkP7A8hKyGDWjgizaGvXjgI1juyakHrxs
	oO0pDEWSNVvKu2UTfmLayvDojQcd43nLxmiZoun/+KNaQ1AalnRnpFCkqf6/hFJ9puEqckjvsBO
	oxhWlOHfaKL5LMrsq6W2ECFU/BEWm0yvDqJJbXYebyiDuTkDqRQ+x+LSSFyIu586B7dN+iVIZwg
	CsWlC8Nq7xUj49/YfhptU2hmirpjuWqUW4FYGyt+yl7HO+I7o04q2DT/beIKSK5foigz1kCHmWY
	+fV2OIi4hi9SgR7RrBiJCcZZi+s/7ks4epngfTmyRmjuHlToHfHJhDMNvH1iaclEdo4BDzbk7t2
	Wl
X-Received: by 2002:a17:903:1a06:b0:2e9:8202:5083 with SMTP id d9443c01a7336-2f03f181800mr331424635ad.55.1796119324571;
        Tue, 01 Dec 2026 02:02:04 -0800 (PST)
X-Received: by 2002:a17:903:1a06:b0:2e9:8202:5083 with SMTP id d9443c01a7336-2f03f181800mr331424325ad.55.1796119324099;
        Tue, 01 Dec 2026 02:02:04 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f051a566f7sm169953575ad.41.2026.12.01.02.02.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:02:03 -0800 (PST)
Message-ID: <0fc5f49a-963e-4083-bd55-1544feb4334f@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:31:58 +0530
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
Subject: Re: [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2
 labels
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201090219.414376-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261201090219.414376-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: H74EkoUgGJLsxCnJq0v16Vq-6JTUMS1z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfX5xGSrdaksVOW
 jWX9w9Pm/cCyYoetpa2H2bV+dNXM79RfEkSeThRO2iGm7bmT/oIMoW26x03LykbJHaC/x1JSyfB
 97jkW0OEv1gZNlf+4irmlZ2FA2OGik3T3zGH2ivwN9ilibeuMZ7nTHUw5jPTjLbv7s9qsnzb6QC
 SNbbZUGwKu7u2IPFNYLbEjLTqzP1M3fJl+k9xR+gBgGfa2loF/chL3ttI9mWNMl0AujqkuAzM1R
 9W6IfbM15Hu+TeIjEyRc/NSH5CbuvV4IbczEjy2K9dPHjSuaRZMA430lqCwHKDusRPHB7PBIEFK
 uo2UQXg9NE0bOhdbIOqxzfwlWISaxF0R60IGJAtiT/H91RYueP+KCcbwMpoMFC1Vh7Lycp3puqF
 kMl2pnyQ9kcBOwkdkm1Dlw4LLMuRtBYXU3ZSB5bsuvR/FEZUQY0cTUSm8XlwqwnBRA0oAQ/PjWW
 kgUh9LIUmqW2p7O5KHw==
X-Proofpoint-ORIG-GUID: H74EkoUgGJLsxCnJq0v16Vq-6JTUMS1z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfX+X7LtdpO8BdQ
 4dKMQOoePX8aAX/94MLfEHPs8iKQyOe1q1lakh4upUThFmC8gBS76OPBPn4hkpgc7hhUhccTG1C
 dQLq9cLDBPF2OdEdFgzm3AAZKVQO9jc=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0e9b1e cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=jadRUFQIl0nd7cZS4csA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010039

On 01-12-2026 14:32, Shawn Guo wrote:
> Nord has three ADSP instances. Add labels for adsp1 and adsp2.
> 
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
