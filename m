Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801975;
	b=Sd8bpR88OayHN8mrDc1uEQeudLkNP/UDbfbRkZ266cyaa2Q1UVmvrlFq7A7NzMdHw1AX
	 TOGfU2OLru6rxvlRfymdHdnnUPwsyCwljVKegFegauH5Bkc2pMBsGDWfpDjQedWi6fctj
	 uGYZWLu0qYGPQ9NacmYgjJXpoyw5pIdBRg8R2cB7i0kqYFR0qtW79+mfat4kXejLb2Zkh
	 zmTRKZIizo0g7uaUjUogFK0W1POB0lYGTqgrNwNaBF68DJYrtIDfNE6ZujZRq3FsE7636
	 JOiWpBuhUoqP5PaU6a8pf8KIMgCq/3DCL+jnbMjp/41ou2mfL+JY67KZEc42FAFPugw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801975;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F7038K5A83UsjgyTsvKJlFUjOCIuYAdCIZ7rsmda36I=;
	b=12ooYiZFoLx2FV/YBPug+h6D5S8yMu9QpJRoLNea0+EfFpoAagQNWtqrhp3jdJdTuLe5
	 iC40J1HgpqfCe0akQ+A+dU1LRAMUKaozkP5vZeqbqAoG66feB2yrPGPKxZyQNmI1PWQUC
	 ex38oKcFTBxuo054vadLdHgFQ3VUDhQyhwRRLutq6p+cOwc++xEfyh6JlR80b6vYlsDqH
	 7Zi1X62ICTSF4la9lzid0OdyBqyz01tRe8SXCsUCPxB8Eky4LjNVWQrxm0fColzdM2sku
	 O2MYzu4Ycby1kdl1uo8rZqk18SoXcW4Vw6/ox4HegkokzWz4gLT3Hakx8tf4kA0ZRhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dr84/hCL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GMbtUatm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A17606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 07:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dr84/hCL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GMbtUatm
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a1Ye1929196
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 07:39:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F7038K5A83UsjgyTsvKJlFUjOCIuYAdCIZ7rsmda36I=; b=dr84/hCLchb3uPCt
	Ski2M0V8QLHIQWyi8tZR2TMM/0x2t7CRviN0WA1JJHf3djIr+7L0/zIg2AKWJGXQ
	HM4zeGLJd5AbBZ/4EasZ+Rqsyio5xQProQdeuaiF9abvqhrQxGrh7YtTVTO0F0zV
	OzHIECpqR0GPXc2Ltzt68efHuMKqGw2xyDMvC38t5o6mP/2mGw3pOrirCVdccEq+
	D7Q7190rdf2YdeDOoshsUQ6d+/noC9Lywo8YPRQ7Fu9CM2ddjF+ocxEog80xyRWB
	p7+AS5fIa7vqtmG3UJjwN2q+BUmpdf/9P7Lgg2rfqCzYSJ7NX8KNu94c6922KCpn
	D6HBgQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amg3sd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:39:34 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8dfc23cde93so442323b3a.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 23:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796801974; x=1797406774; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F7038K5A83UsjgyTsvKJlFUjOCIuYAdCIZ7rsmda36I=;
        b=GMbtUatmi3I88SoT4XFb6ymfThzS6u6oEMKZSgMW6IJFOMX3IkP+o2WqH8H+UXE3CI
         +JougXr3rrAobLVnEXPmyuG4V7xRaQEMT3udeScI9f+tBxvQZnVUyMczJ/ppeCg9FX7m
         9aDCM5lm4ija2A0UBa+oB8kt2fiT3jUiheQTsHtP/fW+OEDvzxAkMTIrMCOunB+dfStF
         R+VElBPNC7L0RjGUtaRzOp2WN2nYLTkM1fl0HAUm2J2kGNvboDiOQG1QNOqqhAmwxD7s
         f5PFolZ6qCj32byaYtIf6wb3Q/+U1OsiuiIXxRU+tnCfDP3DQT46rEiSaxir/FBahomN
         Ykww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801974; x=1797406774;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F7038K5A83UsjgyTsvKJlFUjOCIuYAdCIZ7rsmda36I=;
        b=sgfrcGhcMjxvhflPW9cSany1uEgNy4khRPNSwJXH95Um3F+7LY5t6qcxeslUl3XPAj
         FK/P7pQKtcynj6EZxeF5tXYlcuHZTgkWg7MqA3+bEVqQ+negwPclNdL0peONb0QE4cUp
         5EZ6NPXyUiq/m0uUQqQWGtHKXX4a5py1jxllvv+8KoRiSkx8fOI9qjeGl2LIH5MesaWO
         hyPwLNtp3BTDtNk+ri2n22GlRZDZjsKzWmwTYAQ6USIgxwRmB31NSNLj2RQIzKK5Qy0B
         m1JsfWt5rn864TLe2tnRmradbqI0uiu9yPDCvwo25GeTnBVhS2YilC2NqvikGNzYpJFE
         HRPw==
X-Forwarded-Encrypted: i=1; AL+hErHfz80yFveiff1yr56FGu8n0mrOg3jBw+AJCUPQoxU3s+RuLS50OXlW8MkgxOp7E1rcq+/3cPB7facT@vger.kernel.org
X-Gm-Message-State: AB4q+uHhOXJN8B7e+ER9TcTwmGfvStlIODiLqDTZLJQeh+bRsT6+xcNl
	cciaNs9LaRvKelZHBdexdvYzZ9fD9rXJ6ETyRk5gNpfsxZy/qRaqGOtABBPF4cG9fBg4fJJ4Zzg
	dmSyHZAXStKecKblO5hmd8rbnh3VuH1Orly8fG76A7cOgCzCKKoi2LHVVdfrjeJRN
X-Gm-Gg: AZFdTZdWxIzTHlzD9mMstbdQAco2rJL7WX7Tw04PsARSjTkyqsth+Cq/XJS+aG9wx8X
	0H+QLsHdFeqsoiVft+sDge1k3RWGwahUpRMSfpeoQzJ+WDaSyBeuJkHvgyKrLhSxKPulWCWF5RF
	uOpCo3n4wG0aklxY73LIaza6tt6IB6e3oTvXN1otRztbbYPFAVi1OxVH2fUXMvs53kCYVXvc2MB
	FufIeAgCH9qCWhOYuIoLXA7V7IKMogEvWScsgG6OD7u0K5uql9coZxhfiebreFZZPdLsWzvuBqT
	wM+oDwyp2qQ56qWx4ZrN+QGPkWHHMYmgC+36YJWTkjit++4CQ0nuGRj8PU0RM2yw0qgVjF1sVRT
	3mLVqsZ6L16DoAkWV5JRR51nduWEorzd/l/sjVJKndq6sdDR6Io36pn7reE7g3JK4ITnOIjkjXY
	X+80pIsq1WAClLzMhnOSDt/Z3qc+5hJxir
X-Received: by 2002:a05:6a00:94e2:b0:8e3:671d:c37b with SMTP id d2e1a72fcca58-8e4fffab33emr2156165b3a.34.1796801973943;
        Tue, 08 Dec 2026 23:39:33 -0800 (PST)
X-Received: by 2002:a05:6a00:94e2:b0:8e3:671d:c37b with SMTP id d2e1a72fcca58-8e4fffab33emr2156141b3a.34.1796801973429;
        Tue, 08 Dec 2026 23:39:33 -0800 (PST)
Received: from [10.239.96.119] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc76a176sm1132025b3a.49.2026.12.08.23.39.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:39:33 -0800 (PST)
Message-ID: <1ccb4a63-2f6b-4061-920f-5a487a1204a9@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:39:27 +0800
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
Subject: Re: [PATCH] arm64: dts: qcom: kaanapali-mtp: Add S5KJN5 camera
 enablement to base dts
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
References: <20261209-knp-camss-v1-1-7b7eef66e77f@oss.qualcomm.com>
 <34c67dc0-597a-46ff-a323-f5e3c4399916@oss.qualcomm.com>
 <5cdc8f7c-47b4-491e-ac4c-937619588e0d@oss.qualcomm.com>
Content-Language: en-US
From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
In-Reply-To: <5cdc8f7c-47b4-491e-ac4c-937619588e0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: fNXRqqjjHxhXdahHUmFPGx3ZguGXgJl0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNyBTYWx0ZWRfX59DqHVx/sYRF
 A0bc2wZPlElc8qOjby1GQU/kzvUeg+0qy6XksUmHZq6v3fIUMadjXwGlGVGHJqYTw6zb2Sp5wP9
 KpfbqY6l1tbU+jGRF98SupE/ukcVnhh960KQNp5z9Eu6z8jUsWs2BXtknppd1M5Evm/Rh/qQL7O
 150YSuKEnnzjbXJcC6CLBoyqT8u0KoWgOo1mMueogF4TMYApRiMmuSwc6AoXld82fd8Z1/h5JEY
 eK7NtTWi65Of21Y08sOUOFDKZJGwA1txoVU9rkYThjHEUcafQUC1I0L7YX0xe7qFadDjHP7nC5F
 C8QJH0TD7HIVMUyl1QmI3LYWM6gUs84aA7+WzyTremVscwXkB+0zK797djUJ1Ntg/AdrhBzZnK/
 jm84QruwLV9DSyGuwAkSrmsq+0HmIqNbKoLdRXw/6QewkUH40O3qw79XFPEzJay9MygMglpAqb/
 3+815TUqQcL1xi/IUyA==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b1905b6 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=v59FS0nZ_S2VxIqxEeMA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: fNXRqqjjHxhXdahHUmFPGx3ZguGXgJl0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNyBTYWx0ZWRfX9tqXT0hczsu8
 ycNTkyS3Jtz3IyuBLkztKYpd7/gMxoVKalD03ZnYo9g34DPaM2M8RhaML7MWpqpr/4O21ru/3P7
 UuHds2S1gN/VzLqQDVX5OJPlYJU/k40=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090027

On 12/9/2026 3:08 PM, Nihal Kumar Gupta wrote:
> 
> 
> On 09-12-2026 12:15, Nihal Kumar Gupta wrote:
>> On 09-12-2026 11:22, Wenmeng Liu wrote:
>>> Add the S5KJN5 image sensor enablement nodes directly to
>>> kaanapali-mtp.dts. The sensor is controlled over the QUP I2C bus
>>> (i2c9, QUPv3 SE9) as wired by default on the Kaanapali MTP board,
>>> and connected to CSIPHY2 in four lane mode.
>>>
>>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>>> ---
>> I agree. We should have enabled default QuP I2C in the first place instead of overlay.
>>
> 
> If JN5 must be enabled in the base MTP DTS over QUP I2C, should the
> CCI overlay be removed instead? Why would users rework the board for
> CCI when the sensor already works over the default QUP I2C wiring?
>Hi Nihal,

I'd prefer to keep the CCI overlay as it is. The two setups don't 
conflict. The overlay doesn't affect JN5 over QUP I2C in the base DTS, 
and we still need it to validate the CCI bus. We also plan to add more 
CCI-specific features that QUP I2C can't support. Vijay is working on 
that now and he can clarify this for you.

Camera daughter cards also vary a lot. The overlay gives users another 
way to match their hardware, and that's part of what this series is 
meant to do.

---
Best regards,
Hangxiang
