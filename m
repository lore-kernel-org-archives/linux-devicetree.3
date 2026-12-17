Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498966;
	b=TTZkXu7KpNHWlT30ea/HzRyZGFc9pq9Yygvi7/a94Ul8VYXxCNqafPsLPljOhmG+SwZX
	 pAhJ8uMp7bl4ltT6oVI5r3yKKZKe689XxpPp5pI7txlpJfAddvD5c98OJIssSHueNCgXj
	 eme+4aewxzTwwnoCsWADbK1+BftjIBzlElIGJ6xVQNBQUVJB9oDBJ8sk53TGgssmWZwq5
	 EVkCNskfc2m6uuBiWmkx5g8VnttTPHxmbmn7BGlHksFuubyUA9G0wSJ4hUT/t0AoJPDEW
	 s/iPh6FZQA3rT7GCf5MZKrXE+tF51zVXdrv0LbHkEOazJND+jyDWsiYOLXVirlMn2Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498966;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZWqx5DlxCQ0LV6FdV06qp/LDb+kC1lowW3BZVfrSpsc=;
	b=hLkeDEwwIBPbmzzNkd+ZwctA98ES2Yr/tp0owlECbK8xzx5wYxS6PNXGuE4GCIG3yv+8
	 2xqKvFwK+R2QPyrfbAUPd9KulG9shqxhtcccSiuBXpIMOg5j/w18cLpnxMD/j/Q0FJhWR
	 VOKjaNps8SGeHU27G+7CyXThvUvBeAYPWZ1P3z3XT7IFdoIsEgGpSGMUja6B224Gh/0kZ
	 Q3tf4CyGh5nHFKlNlB8OApX7z9zZwUeCQVIcLEEjL5QkT76CqcNVloBpVd829fj2RQcOa
	 gTHKhFulKkGNJQ9SkosTBKlxsxFt+dpSDYZ91G2gzt4HS1c/HC0eYv37hMTMpbHhucw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xnn+ASKV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K2dTXqhl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1FF606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D1FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xnn+ASKV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K2dTXqhl
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bvdf2395336
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:16:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZWqx5DlxCQ0LV6FdV06qp/LDb+kC1lowW3BZVfrSpsc=; b=Xnn+ASKV+fF7AccL
	t7ybd5yAiJlpGnGqirMldRNh+JUElBSjhbMz2vQq8Wuz7pfy/cRkeIVplU2SKDd9
	fPw61Rklm7/I4qgfJAk3ceEhVDTw9X+aP9Rt3dNFMzYZf8I5546fyY0LwfDJpCtX
	Fv2nhT5P9R55ulE6dosRM9+UbwXZoOgrpJfikGGNsueRfRrriXtpb1bD48lARFu9
	FdohJFuIzeBnZ6wxCvIJE+wfcDhtu4ItngO7i+KgoLZOymskSW443lRiiYq9YBb6
	++lVF9gsEsTKIjJ1i7fmOLK7aSEkAAds15Bv7vIek7EHzgu2A9cI2X+9iHW+F8X3
	pR2qsg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkh4g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:16:04 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-943fffbc5dbso13549685a.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797498964; x=1798103764; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZWqx5DlxCQ0LV6FdV06qp/LDb+kC1lowW3BZVfrSpsc=;
        b=K2dTXqhlYAQ2BWv3WjtKZAsdqVD/6Kmz0+gkSBD81zFnHcOIOUqrGnZzwVehkb64zT
         ZcPecdiWLcgONyGbbIWpuH7XZlDFkZ33afMfQH9PP6JGv0ezZaDnb5IImkp4OuOTtDnb
         0mPii+x3TiLN+DvJxfXW2y1eQPjRHAc3H1AfaMTX7GRipeplW/oFvjo57I+tGTScIfdy
         Ew08jePXtJcIz2BIHTKzJUU5AcOuw8cb1rBmR2TrLgfMRzm/JevTYADU/peKWhD+88gn
         5825WL7lQz8lKoJvhEAyt4iW4OsQcXmytaHGxNAGhyEH26bjC1o8Aw/HfclfN0P4Z4Fp
         YkbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498964; x=1798103764;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZWqx5DlxCQ0LV6FdV06qp/LDb+kC1lowW3BZVfrSpsc=;
        b=OMuTlbg2rru/yk18TqEjoi3wg5SHGmTv2Uwg9X2BN0oLJpv6p41HBgG70zPjgCTurC
         hBN8qeX3fIkKfDQ2bSGaGV5bC5f6+LPqlfaihYMwLno6X68kDBa/Onjo+7B/i/OQ5HFz
         UkVGLz1b368q1u/1cLP5qAkiivWtWt99nL4uxVEEbKb5Pg9qbvVQK3KP2ixKSxcCAmK2
         76npLOuRk+xhju6fQ+WKCUtCMPfeUpUvS0RIUPW9HyiwrsaGFAdohbX1a+ML2YqbozcO
         iSKo3XZSuNygKIDY1Sub6dzH6EHMdKw2tbKJ3DKQqyRLJCK33fgX8xT5ccpHBxbfN8JB
         TzMQ==
X-Forwarded-Encrypted: i=1; AL+hErF7rdniivjrrUNPg1X3+4f/rm7DMqCTIek8eXpg5IpPmhxxyrC92xFH2K7MNu744nJlmW1boN6eu3P6@vger.kernel.org
X-Gm-Message-State: AB4q+uHXd91lf/BnEf+Vx25rqesqE29aOQ06VdlKZmMi1/CAq+1Tz+K6
	4eBSRP83gWo2YoyjhR2WtDxd7BFQf5yZg8qwjhzu5saXUZFpcULpymEil3TgevxBSFY5E++QPf8
	IHUiNI/aYJyQO+8Avg1RbXjF9aGuPxpbDXftRzAJoTYpILgnRtxkjtWbWzXcHnDmu
X-Gm-Gg: AZFdTZcKACs9gKYKeijNDh25ijZDwE9inZkAhlBordv4DhqTForcuaxS5mgOvveJJEa
	uaIohGPbTYVGKzVlMe+iJ9TszAfvOnSNFKU78W7jvWKemeJsyxSNkA4MNueADDfWJvvbhno1Kc+
	mwBNghxlor8hGeOJsya+Feb8NqE+/sDwsP/hS5dDZzPC22QPnPwKXwzXWNKlHd961G1bK2+zqN0
	r0n+mgBa/nGaPNlO0MXCmfyOGoUHeJ0lSwz+00QP1FE4qMoXXEeFByhEltLz12dBSLMCs2abWx+
	n22OxFayfhv7nJDRQVrz/kPvGpMHTt0bGNHfCWtWX32HBZD2UZwFUO7ntb+UebvJux1u7fveVxE
	FX9Szvr7WA+KObBMvNijS4MOxt6ji2i7E47iJUhh2J5QEF7r5szFOlWmaY2XWq0xBL7NTOEZ+/G
	KHZBJ6lA==
X-Received: by 2002:a05:620a:9534:b0:94c:b6e3:da79 with SMTP id af79cd13be357-94f0b74d002mr204675285a.0.1797498963765;
        Thu, 17 Dec 2026 01:16:03 -0800 (PST)
X-Received: by 2002:a05:620a:9534:b0:94c:b6e3:da79 with SMTP id af79cd13be357-94f0b74d002mr204672685a.0.1797498963336;
        Thu, 17 Dec 2026 01:16:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1bd9sm158138866b.42.2026.12.17.01.15.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:16:02 -0800 (PST)
Message-ID: <315cf618-b544-4cfa-96e1-9426141514be@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:15:58 +0100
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
Subject: Re: [PATCH v5 2/5] drm/msm/a6xx: Read the PDC resource addresses from
 cmd-db
To: patches@brar.si, Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
 <20261216-adreno-a620-v5-2-7c05c2aee974@brar.si>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-adreno-a620-v5-2-7c05c2aee974@brar.si>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: p4OI7MQUsb56hFBEJcHcVbz6wgSGPzqV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfXzxBHqE5IDuEC
 JmEM6gQ3hNebnMN1vrTH0EskHyEG9upa5CzgzUtnxbgAt1HL+UfCxYIfKqT8BbHSNnA93kDLgpH
 BPQFGJagzpQJ7hXcFFpNk/C81ZT6uy0=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23a854 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=VU_ZnAhXrbLeQt2rDNYA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfXxYSbO/HHYVCB
 AX6oem8me8WxtMs6F9IbipoXaIjgEIesnlj+RKclzipK9sL2FwV6dIu6/L6Ck7VqGOVd2oLYwn8
 Z0TFBNHfFnHGWG6GBf+wiWiHfuRLgU0mYQGkY1e+zcdjjHdIh5WoTncG9JYHo58r7u36F+FwSsW
 0Cn5TdqtK/NmuxkH5TWip+od4dGUuLn9RT99hpxqzNOF9OGI4nYS2F1uBxAEeTHKjSxJavI6vQp
 AuMaSK0Fw/HcXLn+dnu4a8rb+URA3dfdUlYVg/NFr31aT8k/o5q469rwPjNhsh/feOtZ0Z+jGnI
 mxSKrEFtIrepDimWTdyRPW3aRpjPTNN2q4LIWynSLA84DrmZj4+qUKR9eNjAXggMgr44m25GfQC
 T6lFji+TNFwVLPgm6kHSIDY1XwFPGfdQVTMHV6q+BZgaiCQ5poKXW+/KR7f347tpqfj0HWX9wUy
 JnCWSkNrLoyiVvaFNWw==
X-Proofpoint-ORIG-GUID: p4OI7MQUsb56hFBEJcHcVbz6wgSGPzqV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170036

On 12/16/26 4:48 PM, Ishu Brar via B4 Relay wrote:
> From: Ishu Brar <patches@brar.si>
> 
> The GMU PDC sequence is programmed with the RPMh addresses of the xo, mx
> and cx resources, which are hardcoded per platform. Read them from
> cmd-db by name instead, as the downstream kgsl driver does. The PDC is
> not programmed (an error is printed) if cmd-db lacks any of them, and
> the GMU bind is deferred until cmd-db is ready.
> 
> No functional change is intended: cmd-db holds the same addresses as
> the hardcoded values.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---

Tested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> # SC8280XP CRD
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
