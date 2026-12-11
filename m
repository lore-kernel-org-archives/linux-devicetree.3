Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988114;
	b=tS6drx/pkJcXlQ74sL6X8NaoZG47+0++0je7uQ0GkOfCckGuzCrbz2NRq5zMmB4buHm0
	 +lWAKRQvrt0gjrTe58nn5D75og9vKYVhWPh64nlnYVAz7H6IgKDImrxj9ODyVJtnfwOIB
	 vs6McICNzH8/Wv/GzJKPhGNPgVncHBmqegXdYsw58v/D+cejZXxcR/Cfb6OwUVI9lQERL
	 X/rajVdRZC0IbF6ZnfDKLRCVZHTq5u2xVuurif6w51ChqXOauvM6IVnjyHhMj+GptPPVd
	 VKJRAWLLzpz0xqxysZ2yCDQGReFT9jXGo8tGPk3AO+57wPssIixxt+AwatGYA3LFuRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988114;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=;
	b=fFOQNgGwtzypjZtXFyNKMPmMfKKNvDGjktqNDPuaBSqvr9qvZ0CgEYnx2M3Ru5M1ryZG
	 A6RlrnPyOHjY2FIs8r1cmVuMnkEKtt43ccT2vyda6Ajj+0dmyasPUrs2hod0n/3giQ1MT
	 9vU65x5Fd6W0J0hk3sHu6sLIC+/D6npMmpT4zpnOwekedpi2bLodEmYAt4KbUCwJZbnSx
	 4qkpqO38MuWVWlWsOzNKA6QE6pujnbzxO1Y44oeOQf/Y03rVc7zkrrqvhWsYOE3kwJKyG
	 RFfyCtffoWu2YGMPYdhlK5+pWZ7PxTzAXh6mzvbgTBwnOJQ8yvKDKkbR3iOTLjCv5Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ecLCgC7c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ouwchxum;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DF2606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10DF2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ecLCgC7c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ouwchxum
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5R71483841
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:21:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=; b=ecLCgC7cF58s2qCq
	s1NfWDb2AF2VHa5p63iBX8NWEamSKlGG33MYEupnqNLv736LzUjEDhaag0e3u8nA
	uYqLeCjrOAaohY2lQdjuRFfYp5yykmwZWtbaPKaGhtakk0FrkOWulJBNI5T/PYuj
	1E1sR7fXWmxR6AtjGsMRxXkM7RR/SF+bWIqlGapawDKoDzX4lM34vVjJqkn0bEww
	0bwf0+7UNSV6iif83lEmKRvzHlfSzEwdBKfX8VUB940RmeNhsVonN4iI9X4LyJNt
	IGJ/R6vPp9fAUH39ZQ61sDlN8J0BLKIrjyhnSJyDm/3wHKzbUe76qmx3VH6HX4hF
	+Uklyg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukh29n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:21:52 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d53d0bd3dso8709701cf.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 03:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796988112; x=1797592912; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=;
        b=Ouwchxum3GQHcxN1UC6NH1d8IKY521B7yygUgwUONskQp/AhGnKopRCFWiiw5VrnlQ
         sIz1KMbCaxGGA+qwdjGIBCyO0iNu6++DrGCYg0nqSWu2fy2tEiARTvvEoLHiaPmCdgBW
         bJm2UpCeVfXY5q/j/5v2jVvhcALuGf2lVyqJc0ioxeVOTh0u9OIGvJMT4zsqC/w8k2Nq
         AezGfBb7WXtdG8Wuh4pTu+ncAKqnCYvdbFxfvYe3R3P58JNa9EdWxOcvI+2J1avy2G8w
         FdVEBGecq76X0eNP6fCX1CsJnTfwqBCdb9olZaWnuNUHfTysn48aQV1dGmVzUpVNU+g0
         Ucvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988112; x=1797592912;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=;
        b=gm6iC19U+IH0P2N/cQ38Oxm/g/Vl5Od+WCylj/hx0h9yku/ivXfOqNS6iM0APTlDGq
         48rF4jVyNI/eUc4jr2f1fuTovvNgKnSkuf2hrL0+aofyuMO3/yks7CAbRnG3uJv3gpKN
         MwZJn8f6vBiJnCPfVPSvr6vjrLbvPiz1O2Z+3BWvxUBWgREttclq1JrMGN4F24GPeQZh
         AFbZ3ZGJXeNIdNWz6hyfhscRqkz41TGUHciSKxKj+PGkREgUvjLhlG/AC6nj/iGzQELE
         9Mk0dP9aqKo1iLxynWDmCB0eFYHJ5neRjOB+9G0jdz/fQdLPBOaEMorEFF3Fa4EhL+Ix
         JIwA==
X-Forwarded-Encrypted: i=1; AL+hErFjFfUDS/CMWXJq/PsCqxwnq3YV+D+IIuDhaewHEb49TJKsiprICzBV+Tr+0GeIFiB8qUwyNs5q9IL8@vger.kernel.org
X-Gm-Message-State: APuU4Z9g3K0lR0E3UJ/sGQ2I35FyXyFFs/N7ucXmqWyqofrYq/6xJGq0
	aRD1UePHkj4h//Z4FxlupTE/nvR5EPBHIzk3zNKG8XIjaebdPOX/jJh1rqUZFahqO7d2WN8Ezn9
	lDHT05cxNJ5FY+xha/zorO+yucoFK4fK75zfuNCxwi+dXEdx4DRHbO3D52pp57eus
X-Gm-Gg: AZFdTZc9kQq3nQyvUSqNCwwFVRXAatZ1FZo6faxTRT9SY3LTYgkkmDL1Jvk0pGr9qeS
	dfnLwAdyloUYp8gz8Tjj77HEWw5Bai80nYEqlFc4R0/aTfOcgRJFXu6IwrUcLqbc29EZtpmnalG
	aSxMe4Qyj4mRug2jN6qg2oTyuqFfcqThM1A3Dxa9b8fi9MeI1c5HaZivm5OUnTzo1S9ciL0QNkG
	n44UJjpRP9kAkxbkrVdTAM3oK3mtGEJUg+Ce6N2gReJbNfgK4hbTh8VuCKnFmkA4407tRVlcpo/
	QDxhaQTjYnSDWVVqRmyFiC0acxzCWxwkNvPq4AJKOeLHUxUE1dvLDndxT0xFoxF55Ih2x7Nctme
	pi4SW+jFJj4qIluWYktsIVVbOGDT4CCmyV1aKTq/EV3Tnvj+LauteH0Q/VTUAdCVBxT6i7mFf0V
	IxLg==
X-Received: by 2002:a05:622a:1389:b0:55e:8625:4870 with SMTP id d75a77b69052e-55e9d4f3132mr16511471cf.5.1796988112165;
        Fri, 11 Dec 2026 03:21:52 -0800 (PST)
X-Received: by 2002:a05:622a:1389:b0:55e:8625:4870 with SMTP id d75a77b69052e-55e9d4f3132mr16511251cf.5.1796988111781;
        Fri, 11 Dec 2026 03:21:51 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e3430b8aa4sm5292129f8f.55.2026.12.11.03.21.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:21:51 -0800 (PST)
Message-ID: <cf80422e-d6cd-41ba-b97e-aadb99accfcb@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:21:50 +0000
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
Subject: Re: [PATCH v5 00/24] ASoC: qcom: AudioReach Active speaker protection
 for WSA88xx
To: William Mantly <william@mantly.vip>
Cc: abelvesa@kernel.org, alsa-devel@alsa-project.org, andersson@kernel.org,
        broonie@kernel.org, conor+dt@kernel.org, corbet@lwn.net,
        devicetree@vger.kernel.org, konradybcio@kernel.org, krzk+dt@kernel.org,
        kuninori.morimoto.gx@renesas.com, lgirdwood@gmail.com,
        linux-arm-msm@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org,
        perex@perex.cz, pierre-louis.bossart@linux.dev, rdunlap@infradead.org,
        robh@kernel.org, skhan@linuxfoundation.org, tiwai@suse.com
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261210181618.29458-1-william@mantly.vip>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261210181618.29458-1-william@mantly.vip>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: S-CZ0OR720PajBwgHbXCiO9fetiG5xH1
X-Proofpoint-ORIG-GUID: S-CZ0OR720PajBwgHbXCiO9fetiG5xH1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX917Snl1YihJy
 /Ci8g0gtPuq5X7lufOxhHJH5E5zloPdPcte2W0X+WViX9JKwVvbBB4sohSaIDvp+HE74ybPiKNv
 0hn2jkt/4KdRnrg12ricveUDzII5UELtHtaPVel6Pk/qqWtLQdA1zmg9ocyFwgSfKUjJoXwfmuL
 OfKBISKXl5ub4LcHK1opXYzDAFwMt7KCRmLA4TEOOnyhBPmyuPl/dqaNlwq84uKD+vG9BoTeNvr
 573LIPDCiST5KyrC7DZRI79idiu8cnW/SrvdP0WUM+vOaPTcsdhro96D3ZHsu7wm6iLzvlHUMMP
 ESsUvw6atwoUOhLhLs4Aw0KnEKiQ+SC3DbjdBaa9GhTiEUW3lF5ZXsyexwu+NuwwcRFN+q9zt4G
 jncJCDSleDr1SM3BlwUKas+nG83puC0Ba6GyS/dT1LRcZSFN6loQ8YQ/9hJlyhCu7tcgGrSWsf3
 GFoEydo6jrdrcJB+hdQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfXwgenGe2Kwsgb
 Tu9IvsAy7gWrd/2+EAplM8pPHg+3KX/1a0XMot5lA0rUvZ3zfKITbFfrg3xJNOpJZrl7QTRgc0F
 L2gEf0O1Qi6sGATiGXRS9Y1vUN5gxAo=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bdcd0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=NEAV23lmAAAA:8 a=hoNXsKQCc_rKPoSDKJIA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110045

On 12/10/26 6:16 PM, William Mantly wrote:
> Hi Srinivas,
> 
Thanks William for reaching out.
> A data point from a retail Glymur machine: ASUS Zenbook A16 (UX3607OA),
> 4x WSA8845 (woofer + tweeter per side), x1e80100 machine driver.
> 
> Without SP, the speaker digital volume limit of 81 (-3 dB) in the machine
> driver is the loudness ceiling. Even with a host-side port of the Windows
> Dolby tuning, the output stays well short of Windows. Raising
> platform_max to 87 gets roughly to Windows level, but needs a software
> bass limiter to avoid low-frequency over-excursion. That's exactly what
> SP should handle properly.
> 
Exactly, I will be spinning a new v6 series hopefully today or early
next week I can test full end-to-end on A16 including the full tplg
changes and share it the details.

--srini
> I'm happy to test the series on this machine, including calibration. Is
> the glymur branch of your linux / audioreach-topology / alsa-ucm-conf
> trees the right base, and does a 4-speaker Glymur retail board need
> anything beyond the CRD DT changes?
> 
> Notes and configs: https://github.com/wmantly/asus-zenbook-a16
> 
> Thanks,
> William

