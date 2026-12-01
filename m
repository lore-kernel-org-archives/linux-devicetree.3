Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131922;
	b=FKJgqhVzXaAUU+F9bm9wiq/0vsxPeRvamfFORcGTwVHbUQsOudS4exuuGVuEKVu7pCV6
	 KJh5mnA2tAlK3VvtCARdBcKOSmGxnnNQPwqqigSFSYfInOIzU7z+eRdSya+6DIYtuoEHZ
	 2hlgWQl2Nnf+T+We1Rb8aLW59B2PW205FY8vuYdsCqYGCYa6t8n0NwT6w4GJ7Ws+ghq02
	 407pCIOdkdh+HeBzBVbQAjPiozgjkFa07bUNdJrX0yqM0JgMEZaa9nZZbMnbcSgYYGe/C
	 A6BVfwzCDZCr3OwnUPz2o1jcxhef0HYr3BXNcPZ43tHOKSjDgbhoHuE0Q2ViCZYouIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131922;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q8l5fDwyxpbVDMuIvTFxE8vm4p99OvGRsyYfG85z0dE=;
	b=rkjGNwlQR+s5Q5ZIe+9OynTD+CUMvAmvRxnhMiAEgQYexZy4cH8I7geqKBj9sey8XzW8
	 FwjaFx4yzjnjxjs6kGMUhWCXXk9pEjQqR1fxiygwdxpQokHI3Ygwke0H4qBUKxrEw7zZb
	 qkhE9nbC8OyTl8lStevF71sohumCgW5RE+wu2FMQD8VkrHsnRf3UXNRa8NXJc9pyz6/Wc
	 ClqSQ91XuQxtd3AWz+XzL5lxThQz1Q/BNONahpbQ20vZFpPbEzsNR12BeUwLoGhWp1tTl
	 qA9WwQil8gZkMBSpk1G0pXopo2YclMvWnYgh2HQLn1dwNm5i9zsnxSd+trQnKyh3/6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqfTF6W2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GKgTss2P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52784606A329
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52784606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqfTF6W2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GKgTss2P
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1bSp1172519
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 13:32:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q8l5fDwyxpbVDMuIvTFxE8vm4p99OvGRsyYfG85z0dE=; b=oqfTF6W22nKuUabR
	I/3/5+PG5oRcd/Wl9zU5/f36Ih6ddReXWUPqAeQTDwEWwBNztgEfszUOwcCQF0jG
	BJDRTM4OJXPVt6imk7ariMJh/nuJF8A/isQ/tCdDGxbFcWmqSzAGFTqL1HKTuXhY
	9U5c6/9mc1SwrxG3uiDa1LlYcxMUTqjNXqs9qDHZeJMES8VbL8MetIoajVkNKKiH
	f3Mpe8whaIsQ8frY8bzP+zcGmJ2tM0K+WiTpyuKS2zrgtHEcoWkKg3nGjLD3oGK9
	XXY16gFbayJ6s9rsP88m4LjnIZbyF0udXg50yn/WSBl0uni72Rq2dQnikyWcGFcO
	8UHAtQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts27vd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 13:32:01 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so4545923a91.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131921; x=1796736721; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q8l5fDwyxpbVDMuIvTFxE8vm4p99OvGRsyYfG85z0dE=;
        b=GKgTss2PpbDE8JN4AqWsFqFCAVKO5DPPSJwzwRb2mTuz4r9ZUDozoOqyJSOLh3WDBN
         wWuo1+Q/B0F3gCc0UM/zxpg4h11JU8B9D080LeOzaFooWnXdCRXVBXFqAokyxFG1+ofd
         69FnJkGSJrsZ9isC91jS6l2qD+NmPXxbCK4UTjCZ7WpM+YjEqXNPuEUNHLOb6eX5AmEt
         ey6bWds3he+/JMBeZTbZVa1xme3IQ1bphJwbbvqDIKKRgurMYu3RRdCU9oglijjhjZyS
         exU6h5Ki1Lnat0rMmbVejGeeptKsTalmgYMnHhcdi5xq2VWr3JLKIKKCDY7lb7gMZ3Ll
         vH7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131921; x=1796736721;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q8l5fDwyxpbVDMuIvTFxE8vm4p99OvGRsyYfG85z0dE=;
        b=YJjw1NGYKI/ToG7O6QoV/uLRzfJV2NLZK21fF7lj4VnT/QaGSRMxiFLIM1NUUw1/Fi
         cyMHlwn/bIEKMkdWc5QUQPMW+QT+0tFFXTixEdpjCqH4Bh06dvjDDU8jUgGj24SHWmwS
         lydLw8fPJPXes1WX0R7NWLEB+EzaIrbyKhVEc9RYvYAUHdd3hQMVdrAo3YcPeoybp+q5
         DoAVQJ5dc+0j0cQrHSYT9nqr3qCrCcJeCFXpHzF2r7+uNxv3Nk1KB7ydy2HS7+klFP7z
         N2msx7a+RePePK+uNwgZ6q9vQHrt2olz3VlEB556aF9e37N+mJvqu7eLucDe8eOzwXPo
         SQ5g==
X-Forwarded-Encrypted: i=1; AL+hErEZyTqvJ4mAvmR9uAtlzIuvaMnv8zfecfg8I0UtbAQqsNnqLZ2twXGzDcq2bZ/iswMs2QtFORO3RgRX@vger.kernel.org
X-Gm-Message-State: APuU4Z9ySXJta7SE8TP4UvsLlgLawKmCl0L5PTgz8vaDZY5HMhpKWdgo
	bD+ibeOn1FfKe52tLzu/9X8QdMBKSnggSoTyfsiLj1oMQvEmKJjX6L/kMABv3mhktWEinssmJIm
	xkj+E7b8ttQcscZUI0TRdFwrDDiRLwdVGSEY7YmCbG7We/nnlia/WnhC0sM8owcss
X-Gm-Gg: AZFdTZfz/ublBxNSTZFjAvBsjKYPf+4grGL8wxwl00rDBqNJc8tnZN84IeIBWJKNM80
	Hk6LDjUsm4YZLlPEumFJvFQmGkv9NZU2mE7t3nHM5O9ssTh2klb7zsgx01PG+BGfXXK0QbmKm8+
	PFkRRqfa3dXEiC/nhxE+lTFi+yaaMKj48V/8Jsrr1PR9YIq5qCP8BOdMyVAxq1+SbA7eIiG2YG8
	NL1ozmjNQ3yt6MxJQxDr/Wjxq1CMfK7RTqzY16bFO9sZmsc5Yj5mt1hODkcromWngRbNh+dExE3
	/ShGgVAYNvTcLFMN3IzA2NN7hJ1rkdmu1COOkr0eHJVzEs5xTB/BXl4UwKF+vGD47o9HrsAI/sC
	GaqAVNTrXnxuRcBxx5TYt+husEXgbulqZePFak+Yfk7GOSFHy6GVOOydbFrWjGbjqfuKf9qrbHU
	TWsil2Low4rUmuDqtmh7o+HO7SARpdQUnix1AWvwO4iZE7vMfBWRbAnKTwlc0gitmw
X-Received: by 2002:a17:90b:4ec4:b0:3ac:adce:60be with SMTP id 98e67ed59e1d1-3b41c8fe3b0mr37451213a91.21.1796131920562;
        Tue, 01 Dec 2026 05:32:00 -0800 (PST)
X-Received: by 2002:a17:90b:4ec4:b0:3ac:adce:60be with SMTP id 98e67ed59e1d1-3b41c8fe3b0mr37451173a91.21.1796131920002;
        Tue, 01 Dec 2026 05:32:00 -0800 (PST)
Received: from [10.79.116.36] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm64634742a91.8.2026.12.01.05.31.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:31:59 -0800 (PST)
Message-ID: <bdbccc0f-36d8-4718-bfa9-b30d2fc2f677@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 19:01:53 +0530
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
Subject: Re: [PATCH 1/2] dt-bindings: pinctrl: qcom: Add qcom,remote-owned for
 ownership update
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Prasad Sodagudi <quic_psodagud@quicinc.com>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261106-egpio_fix-v1-0-569d220a4748@oss.qualcomm.com>
 <20261106-egpio_fix-v1-1-569d220a4748@oss.qualcomm.com>
 <20261110-modest-significant-ostrich-8dd408@quoll>
 <396403af-1505-44b7-bf21-8c656c64c936@oss.qualcomm.com>
 <a2683841-a169-4cba-81fa-823553f37159@kernel.org>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <a2683841-a169-4cba-81fa-823553f37159@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX1qKuSwwVnM4g
 8n2b4CTqaO1dMge/NuPSW4YqZqM2Km+hvQDnA9nyzxv1UDolRThb+KfZ2NEaVTP6LKeV10OC0nA
 Wa+VDezmhlaYi7xp93FV6sSYHXKONYveR9CtbgfRjJEbdBUs1lRTO60poL9hdOkM4AuLfZ9wA+I
 G8rPP4v7i3naJgZ2Yfx7A5k4HwoWSztobh9RKZvb9oA6rdVwK0cXwqUxnh8wKYQsGMM2IL+gxQl
 rt5dq3Ekcm1K31DQY0OKlci+4iXr32GTgiXh0nz6LatedQZ5dZuuUTkMqicxmxuwWyB/0Wg7PFW
 f6mqcqTFNQPeHZETTcIl6ASKrKRpvxY1BcI28anNQia3UgxHWBO8DWFjHFdtJ4li4dDY4AyUeOo
 82SdbJOTgKMY4FlIurm7tQu+ioOa1U9bjs45bpyPvVOu24TTzmgMnE6OsPtnZwoD4YABCRpe+PM
 fbA/08+0hmqLTkjBCng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX+2tTwqNRXl5a
 uz14yXBAPmiG4GkXAy0vWiUQu4wympQvzeSna/J9f0sps1qd+Rev+5rFeCIlDWFZ+/pTbzLqfIV
 hZrEr951lFDOLGNdyw5KRJKbHF0b7Xo=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ecc51 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=NxW8KAUiZOn2nuxzJNcA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: SQ0biJl6epAuj2h7vDOaJurE0p09i1sD
X-Proofpoint-GUID: SQ0biJl6epAuj2h7vDOaJurE0p09i1sD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053

On 11/25/2026 8:02 PM, Krzysztof Kozlowski wrote:
> On 25/11/2026 12:35, Pankaj Patil wrote:
>> On 11/10/2026 6:58 PM, Krzysztof Kozlowski wrote:
>>> On Fri, Nov 06, 2026 at 01:29:41PM +0530, Pankaj Patil wrote:
>>>> Add "qcom,remote-owned" boolean flag for egpio capable pins since they can
>>>> be owned by remote island io independently of the selected mux function
>>>> even if function is non-egpio.
>>>>
>>>> Presently egpio is treated as a mux function level decision where as
>>>> hardware programming guide(hpg) specifies it as pin conf level decision
>>>> i.e setting egpio bit is independent of selected mux function, the
>>>> driver/apps claims the ownership of the pin if it's egpio capable in
>>>> case of mux function being specified as anything other than egpio.
>>>
>>> I don't understand this. If the pin is not owned by Linux, then simply
>>> do not list it. What is the point of listing a pin configuration which
>>> should be skipped?
>>>
>>> Best regards,
>>> Krzysztof
>>>
>>
>> The pin is not owned by linux but is still being used and driven by
> 
> If it is not used and driven by Linux, then it also CANNOT be configured

It is being used and configured by linux for the specified pin function
in the dt node, the ownership is not something that's expected to be
exclusive for egpio capable pins. Each gpio has an egpio present bit to
indicate if the pin can have non-exclusive ownership.

> by Linux. Otherwise how do you imagine for example that remote island
> operating on unconfigured pin, before Linux boots?
> 
>> linux for it's intended function specified via function= property, which
>> would mean the required mux config for the function selection has to be
>> executed in Linux
>> This property simply allows a second driver/peripheral to use the same
>> gpio since it's allowed by hardware
> 
> 
> Best regards,
> Krzysztof

