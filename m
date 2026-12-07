Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645905;
	b=5rcaw8iqM6+97euhNiwsU4NljG5WfYVJdbTwY/Zll2pdEtztJptPGNMIWwfr8gxSQVjW
	 hQraxraCJGlNF4zsauSwGH9hr0o3Be0nA0neHdrFnXNPcRBrj3f8fdiXQt2YJyxL2PVkG
	 4XozUHRHgPVFXcCN2AWEXewb6F5XztYUAwvF9ELeXCOUBLi8JcLdtjUcFPsYlqbk3+AIJ
	 3x2RZlJyC1hwFu0U8S7vF9BN/I9F1SkTjATBS9Bl5Gzl48oKtWYSYeB38AWHzD2QaaDZJ
	 651hNrO8OcX7Jbow5EDc3WfhPpEQB213+A73n/zKki1iDIO+mZ++JOhkdIq5rKx/9bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XjL9bSRlLAgEyboUj10eflPxytHpWRh1U7WxD82JURk=;
	b=pHFwBYr/LSoWfs7SUuP0FGU9JFoaCpmAofwTmB8eYLbeqzfobacZtazWZ0fQ4lP3Vcn0
	 BmdcO06n6CXijbG7K5s4g/DIcg2aZH3w7uKLNsXkDeXlO0vpuzCfJJWGW1zAsVGUekpYb
	 QsQOZP5HLT/omjbn0lOg9KAjCB+Qqz6GmGc6zWTGs/K3kP7sO8+xw+ILlBZDIKBtCavQL
	 0glScZMGamfkeRKNk7UhAsBFCvkkJZswYl/cBf/WFA+H9JhssbHqU4wMy9P/yW7OE38V8
	 iwQwmT/ksLfliDe9dBYMDvssYzkj7MzVXYTJ+nXbIFG3YYuSYxG/MnP8nQTuCHQ0f3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7DjmNBS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PUpF0LiY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C05D606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C05D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7DjmNBS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PUpF0LiY
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AsJld2889375
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 12:18:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XjL9bSRlLAgEyboUj10eflPxytHpWRh1U7WxD82JURk=; b=c7DjmNBSG1ZoVyjs
	L+wGc7wmrwdzTXYXWnEPwKRP1GazP3wCCYOIXjRcOIsAq/99leVa9ELIaKSdNEoq
	JxWu52PW7LC4m+rZHYHAUR9V/m3j3Vg6WhL8RbOI+YPQcJud/5bxyS+Pb48PDKxu
	bLN1jQHxEJd0NgDQvaoIfEJ/Uo1fnuqRQRn34/xvF2DfQsKYB4mzEligEApS2ksE
	zn3KGR0ZkGQRJZmBSoKV9XCmW9pIEnyF7JezniQF/PhFy6H+wxfPKtxyz2w9ialM
	AFi2Ze7hLLZkCJkP1HCKOM1dFX0gnrtkGKm+O2OXW6iRJSqUVoJYwGGAeafp6zoQ
	7KqmmA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf40a39-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:18:24 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55c4997063aso6367031cf.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645904; x=1797250704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XjL9bSRlLAgEyboUj10eflPxytHpWRh1U7WxD82JURk=;
        b=PUpF0LiYJnnwXNEF205kgAZOoCP9lY+NfsGSGHq7OQ++pNHxMO19JpkWtdonRPdT84
         uZoyvJMy8P1CLApQQ4XjkvI79rDRDaMRkUMYLB/13kuTHvExNgfLufpQrZkc3oH3Z2a3
         QwxXssHTI+W7GmghI7lgzrGh0rknKUqZLKRS5W9/W+CLbxKf+z9A5/Rg6v2iev12KwMu
         MjGkwZ9+xQCjZDPiPqim8GvaZfejOlz588LHf+DXQo5bF8g4DJYqCx3ElWO4WJOcSG70
         PXZ8yFAbXpSHgIUMT76qe90ZEPpzUExHDThgyM8Q6ljkg9qenMuXpcg7o29CwOyT1J1Z
         psfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645904; x=1797250704;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XjL9bSRlLAgEyboUj10eflPxytHpWRh1U7WxD82JURk=;
        b=qnFdIODFLb5Rw3Q6SkrfLMvPB1pJI2noPqHetyG7et1YbnrAOaEjpNEg+pEqfNABE9
         CJzb+Puqpiidu4dHpVVSgrIHF7wwkd9fOtXVQrbA1cjtw0YUf/KRnqPQ9wcYi33jRGOg
         QhVN6Gw3919I9CxIwJLoz2HUctpNB3M3kYdSs82J/i0ifQa/t2Ad2W/ExFThRWb4ZYnY
         VMbudRXI7PYaxhecMOgG4HZVplCF5ujMyzg8SQyd+uIWtS3fiol+E++KAxdSgW675Q0o
         KGUvCQ84Bmw9Yw3rOmZRDcaPL1KXZBNAXIRl6gJ9csc6auGePaUICrbfFpQiQN7dDgX6
         /83w==
X-Forwarded-Encrypted: i=1; AL+hErEeFsd7cg/+2QoDW1H5edjnh7S1HwG3c4gV8MTIJ8cCjBJLcK1mnjlTti2ZRBVHhBmP7x3Qsp58smHo@vger.kernel.org
X-Gm-Message-State: APuU4Z+1TafXNb4dVcvu+WP2f3f6OHDsu31cldRClEBI2djqj/5uphbB
	AzqoeMUGXhgQTXH/2xE+nH7BB4UAJCCBQQH82R1yR9BvFcrUch4GIRuUMPTgEk/9WMLK49/hliZ
	3RDaW0Q2LnKiieWYV8ptUVqvCN5IzRkvEDzhCRcgaLz9JgfqvE10Jw1rsr+IXOvR34BRDxGHY
X-Gm-Gg: AZFdTZfJHVtSXbHPexHU3h7Y7IPzkXnsuoFSuLzBBS2cL/RjTFDw9CeNn/srVU9pU1D
	4w38++aKRVdxgyqsVzNviueWtfyg3IF/1oV/wMvqeflVu5Gk3FWh9F8p3ShQZ/8skJr5Jmm/Ihz
	8hsFVwhnG2MbtGg31qeV51dS43TB4PZSn2OS6I4UmEkpJNBh1hPmqE5XB2G66KCvdeAJ71cc/ZO
	VSb66hnnX+SfzKipG2Z5Iadu88wOqJKJeI06Gg2o9Snk1SOu0jvvNsG7v1xR2urykOc9DllMfTB
	YJS6tx2SrMWPROItbioDVyLa7Vsvd1iwjK6cANBC7h36LpTeTH4pgsdIATCeed5L2fVW6Vt1Xig
	CKs1/aObazEbBnyk8vdfhTJJ3HXIPnxefxqG3n5w3sYAA+UEc/V+4wcaZHb/7tfkXTWubNA==
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr116536111cf.3.1796645903537;
        Mon, 07 Dec 2026 04:18:23 -0800 (PST)
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr116535621cf.3.1796645903063;
        Mon, 07 Dec 2026 04:18:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fd01sm422523666b.16.2026.12.07.04.18.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:18:22 -0800 (PST)
Message-ID: <c7abf69f-eab2-45a5-9d54-2e409c48d7d0@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:18:19 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sdm630-sony-nile: Add missing SD
 card detect GPIO
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
 <20261207-sdm630-sony-nile-some-fixes-v1-3-14a00d0dba79@minlexx.ru>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sdm630-sony-nile-some-fixes-v1-3-14a00d0dba79@minlexx.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: DxOJzqSRoUjWWFD3eVwI98xRMTpYTwFP
X-Proofpoint-GUID: DxOJzqSRoUjWWFD3eVwI98xRMTpYTwFP
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16a410 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=ZEkBDfZtAAAA:8 a=EUspDBNiAAAA:8 a=RaWDrJyAbOhMz-3v9DkA:9 a=QEXdDO2ut3YA:10
 a=zgiPjhLxNE0A:10 a=dawVfQjAaf238kedN5IG:22 a=IqjDwHP2KxQYjTbYCZGP:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfXw6UjqlfAZ5cd
 cNrddtI3SRyyo2sCi+rN93JbXSE0WKpKTNM26NlRWrWCuc2mYdc9xCNXojfOUuuUfaK7Aha+Ggj
 zzl/pUR3582sv9ACmO2YHv1fzaWQnvk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX5mEXHbk4/MQr
 C6soh2qopvv9Cm8St1EF7iuECh/C55OS75nuyDpRozeakrTIVA4UM2cVJL5MZu7XQRgnqbXmT6M
 lIQvTpdkMjmDSyl70YEOMrRoH4bblakriZvZ9nntzO4P2djrctcJi4jjY1cYzj62Xt7EzuvJ87/
 cxlzevH8u32NKXKMQ+8Wj9Ht3EsYz0ZytsMG7ZD3N9tCfGp3qZOCh4ehOlgjMQrk//sTLaBRfdf
 Bf/sryhQraHGuwN32uZ7gFQTnNxE9Zi61k/Iqk4hUvPGh4vGozcXYb9Te+lgNtSTecOxKZU5Ox5
 hbOnAiK3XscHAuYWr9QiyC/2lHFW7+wnUbSvN7+IVhSwgVHPJ5L6AwTpJLTj616zGwO1MxCvSd7
 adm4wHlhZj6cLAhgkmO/K2+YjFEs9S2BKx95PrCD2yJBUAZmDHss+AkpZioLROmeH68YsBx9oT6
 gkKhQn/P9X79NIFs+0Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070038

On 12/7/26 8:08 AM, Alexey Minnekhanov wrote:
> Similarly to other SDM630/660 based board designs, and also according
> to schematics, TLMM GPIO 54 is used as card detect GPIO. Missing
> cd-gpios does not cause problems for linux (driver falls back to
> polling), but is needed to fix SD card detection in e.g U-Boot.
> 
> Another note for Nile boards, due to combined slot with SIM card,
> this also can be used to detect SIM card presence (schematics call
> this GPIO line "SD_SIM_CARD_DET_N2").
> 
> Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
