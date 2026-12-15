Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318238;
	b=GJ91azzlIefrI68fKpovcX8h6vyzSkeTFuYD5hRHG2Qai4Bj/r6G5QTJCEuVpAHBWJBY
	 eXZkBTvUYgRLAcSzfwc+2FNmjXZEg1pomcOytYv93U1eO7VP2EsGT44ArdHnUosKS/5EX
	 3jagPWWwAYZ42/dgjQaT1o0o5TBZlk5lEQ6QhPX1BZGOTuaBMf8pdEIV/KxPvyVvSBnkK
	 Ou9veiHpoNTVYd7qev0ejnff8dqIs4M47kCL5/2Ju4pVC0jcBsf949UrvuPU5ELn0Ynsx
	 AU+bd0fAUgIZJwh4JSkHdV8YxyHQPw4cKT2uYEQFPDLnu7sf3eQTu2hGiVqbqp/BCLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318238;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=;
	b=2goh0yfXtAOv5AmXiGu31BvWFzpOYT5PB3rbyjTfKxF/irtzn/f5Kvwmu6UDLmCi4cLA
	 5lo3/l0s7v2Y17g7rTRZW9k0hcNW/jneBh6qt7IZ/IsDv5WSof3hyHWxTNMwKEO81fvBR
	 g4DkuCD5jrBAQMG/b3eG+qo9OrPEg4smaflMGRxqcr8V1/JaWO+LhZE0dtjtPF/FMML0D
	 ZxmTcDbAsxdq74wzn8dElIjL0NS7iK7x8SVf56MxF39csg9nFAN71mEJ8S27Km7ekkMYb
	 H/b4OM3Sb+GHV91w5mZP0I7QwCfYPb0eLvB0AdFQycTb2lJGidekyzOVIVlJIalzS1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GTFzyq0V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jd+layPH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B142606A681
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B142606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GTFzyq0V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jd+layPH
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GQDQ1867523
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:03:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=; b=GTFzyq0V9/Q7sG7D
	cfKnifBexY8Nti5Jt4kj33j/CLhyND4vfe8CDfUyZrOGe00hRInRuxZ0ZdDnppNU
	NPbBAams46v1AR7G39IL0zQMHYnS6mPG64mCqRSByPY9bWeh+eLZcqYrlFCn1QY9
	p3b2W6PotdlVBD5RBwyuLE16xMVwweZsSRQ/FlipYteCUkMEBBTHGXO5/dAhk8er
	7eEEIfmH31/nMFYrvf1qd+Gr67TGGAgWAtNKlgfHFQbYR8hRQBN6rr7ieKmoq8Hr
	hmoJlTiYEJ6J+0JSXqwXsaH5qOGjiMOXE3qEmVOev6KL2LFw9FsTOAOOBerCuWQw
	bHKjwQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcmcgx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:03:57 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9136bc02fso711760a91.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797318237; x=1797923037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=;
        b=jd+layPHhoKv5UQMPPQXdHXQ27inGxWY4rIQEyHA4oQiwmCFKtm/0mNf0Itl9ZpA2o
         amUtc2+vfzz92hDESJh4I04oImABEkGOiWKNjkuDVHGlxlj8qi9NsgZwObvzD6ihBLH2
         YINH8p3uxMtmeZzL2hTyPz1nzkhSPZAfcbB4kZKe2tUSNzHKtt9kUZBv5SRpmh7vz7zs
         hQW+3Zr9wbdXtuIaTJotnoKAGH/frvbwugNPkOxVdwRfm+C9jbb3JE0ox0swHcg3EYAZ
         0MudjXg14UH36puKoQea11jHbP16+EbjANj6oCezXhVXw4A0bsiGifvRjpXrcsn1sUSh
         eYaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318237; x=1797923037;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=;
        b=EuCI2Iw3VJV4fFaAryJFDMuAZ9yOGoqxeeyVBcxdfQkrh/ssqoGLiyihE1NJtJI9eV
         EimKRndVUOyXsoZLdREvyZ0aI4eFT3lfX9alrJIey/3+rXnbei5Osv5VvbYGbc4AjP1d
         Tlx5wH5uJFjIBuzzG0cfmcLXzRxqs2fXBSB+IoAZFPj0vpUaPisgHt13fe6r0q72ATgM
         APppi/6ojQv6pM7KIeFYplCXAOgGiET09LgkVTkR+sSd9NXTysmomBJXi+8W+8CStFOi
         8XtqVHMwapT5U88rHo4MTRH6x1L0DaRG0K/th5PXN6bo/YKSUu3XH/hkAs3rAOu/+m2C
         474g==
X-Forwarded-Encrypted: i=1; AL+hErHt3WY9GFqjhqNO4KykC05J5xDod5NPRHSdBt4zqpw+C6F6RKYbm72gfEHC4bRGt9W4revTUOn/J1O2@vger.kernel.org
X-Gm-Message-State: AB4q+uH2csuKlXHn60SOZLXXD+cytyBdCC8+8W54IWLGsfTK6HXupUOD
	h3AWfHFuVIXxoGFWzmmR/24UEx1TEbj90XAVJXIyacQp6nnsZwkS5M78scmPnhWS9elNPnQt7sF
	Q9XiBqHSXxcBEJAyH4jgFv8YADoc+G8EhxCP/1Li+m7vm6+EX/mp14wqPyEv29S0l
X-Gm-Gg: AZFdTZfoWFkQuclLGEJxf/uXE/8wpvF5kd8fETXYeqYJ/IHEZ/OoIpvpL09i7lTEvMl
	c2+YdsMHJTdazKRolAUmtV9vH3L3w/NJ7tB2vU0BKivwQrCttcFzHKWAHCG2Hyx4wJh20jYEJJR
	OotwnBtcaMnPLK3vn0COcjCBcJckKkXehdPkusYGoeboQlVzlDe3PTY8N0Rxa3SGoXN3UM3TZtd
	xhqmI0eS95Wz/5FHCjc+MOABadI77sVF7ILsTONQwk+i5u3Or2JnR/Pl0zNukOMdalzlLELl54j
	UZn7S27ek96VaH+BcJUHr493GuYb4gMVYkwMqSSQJLckef/Hokl5Dj3B4QGs80fwkp0lhWhwdna
	CACEDJbY/FbHSe50vBOa57pNHezhGVVnkbxVE5aphXc2Nb5g9H5iDAHhiopKp2wfSuOcZAJGIFO
	0ML+fPFXO6t5oEgNeHrHjfKSenexXONu51+SqOj6zoyRVMPA==
X-Received: by 2002:a17:90b:2f8b:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b931c9ca72mr815817a91.2.1797318236566;
        Mon, 14 Dec 2026 23:03:56 -0800 (PST)
X-Received: by 2002:a17:90b:2f8b:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b931c9ca72mr815764a91.2.1797318235962;
        Mon, 14 Dec 2026 23:03:55 -0800 (PST)
Received: from [10.133.33.74] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm1924194a91.17.2026.12.14.23.03.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:03:55 -0800 (PST)
Message-ID: <495dddbc-8dde-4722-bcf8-e635716876e2@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:03:33 +0800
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
Subject: Re: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache binding
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan
 <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
 <20261215-petite-garrulous-capybara-bc37c1@quoll>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <20261215-petite-garrulous-capybara-bc37c1@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: NRatm99eCD4yWw9YRdJlNOTdDcuZrtD8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNyBTYWx0ZWRfX4JAkj2fcgDA/
 u8dOF7TK4Z9VDnGszTUaiBh7Qz3FpHtuUYFP9196DhdZ1Hlzosbd4br7PwO3gwWm1nV6GUkKsoI
 p+JPoAPvX/HxllnwQAe8Ijezr0RqbogIH5Z4z4dPH0yIYrj8PG6nTZpIerhR98ejB+tKJa7EVlB
 PnxD5PiIPQyVwYgQKERlK+GUTzEGdME+aPLI9UWJt4WfG/IMU2P0MfTt3S8aSBvxMDbQ4dCYapX
 tH1fCYJuQcmQAsZrLAQ4TYbUIUXdF0uxS/gZHh3/b3j1ftMZCOaA0WkD130QthNqY1hITQGtWh5
 gCNNVd9jfcbAnlkftV8Z5dpiA3OOBeAGCvSx7DNq9GybqYGW4ycveL1HetK7zUqI/HTEQBparpd
 tUFLhWaryiMZrElxtmsSP40r+PItOfxuN6zs1w+016b74QTEiW5EUyc9BRyCr1a1tOfIAyKFqNa
 erBwACLj99booybffAw==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b20e65d cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=KhlFIAADrHikXfkOj7sA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: NRatm99eCD4yWw9YRdJlNOTdDcuZrtD8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNyBTYWx0ZWRfX+M+5cBojp5s/
 PkVtqleSwmjQtVATJ+ZoEOqFfshVimXgjBzjjCPQCDY6PqyTIsopGuR+uTnYzs+x8BlGPdjKout
 EuuipwxdZJi8p6qODIA6QG+W/trsHwM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150027



On 12/15/2026 12:52 PM, Krzysztof Kozlowski wrote:
> On Mon, Dec 14, 2026 at 10:55:33PM +0800, Yin Li wrote:
>> +  msc@0:
>> +    $ref: /schemas/arm/arm,mpam-msc.yaml#
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - ranges
>> +  - "#address-cells"
>> +  - "#size-cells"
>> +  - cache-level
>> +  - cache-unified
>> +  - msc@0
>> +
>> +unevaluatedProperties: false
>> +
>> +examples:
>> +  - |
>> +    cache@19870000 {
>> +        compatible = "qcom,nord-l2-cache", "cache";
>> +        reg = <0x19870000 0x2000>;
>> +        ranges = <0x0 0x19870000 0x2000>;
>> +        #address-cells = <1>;
>> +        #size-cells = <1>;
>> +        cache-level = <2>;
>> +        cache-unified;
>> +        cache-size = <0xc00000>;
>> +
>> +        msc@0 {
>> +            compatible = "arm,mpam-msc";
>> +            reg = <0x0 0x2000>;
> 
> So the same address space as parent meaning it is not a separate device.
> 
> No need for child node at all.
> 

Hi Krzysztof,

On Nord, the MSC is a hardware sub-block of the L2 cache, and that
window contains only MSC registers.

I propose keeping the MSC child to reflect that hardware relationship
and dropping reg from the cache node. The parent would use ranges only
for address translation, and the child would be the only node with a
reg property for that window.

Thanks,
Yin


> Best regards,
> Krzysztof
> 

-- 
Thx and BRs,
Yin

