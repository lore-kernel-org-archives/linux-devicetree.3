Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811658;
	b=eDXZBTTBZQXtYK+Ep4tyg/o8DMFZb53AJJZMeoFqGT24if+2Bblk/eexeT3ST0Uvvjwl
	 BIDbeQm4pvk/mWOEuENygWPtbwXuHRzlmLRmzZgddI11C8lBv3ao4Xih0/a8q9c+ocxGy
	 FlLwcAMea8YjFqE08Y/q4ICAKCuD4zxH8ud/eNgRyXwnRk6MwUrNpGtoTJP1Vdj8J8DnD
	 Ebe6sunr+gRDPs3A4wstdG2o2HyNHLZBAsU24rMB/AqFoqxLJyeIcGgMhtrjjzp4yyThP
	 X37xvqzozyqqHogc2TwaRrhqQ2OMpiGifHopKmKKa3xI+BYNFdvx10DDVFJnqGhPaMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7olu65qBLkQLXkL1tSV8OcVx8k31zgu6+H60auAsOTA=;
	b=tsN5VeUuCMdGPy5CnR4hUpGSs1G6l5Y8GziqfdkSzK0RnM7aaYKm+lBJ5XH9sIB5CmnN
	 kC0IEUnl8qJ3MVruMCtZ0tnSksGM5Wk1h2J/K6E3L5DJcr4oxNNsc62uTomXGw8mdHe4D
	 czB7dNr+9IgW2zX3s4lcEzTUACSqF+AbwlQ5Txt3LdYKBAED5oYirrG6TbO8Os64Si8Kv
	 sWR7H82GpM06/gDBckDYyNWJ/cTcRcjRC9YviAnxZ/jMB+qgVe4vyJX/uQXBeRXxVL82t
	 P1NTYRJPBAA8NePPJRqsBPg3W51pJ6BsCvHm+ywXezLSEOYWbHS8q/Co2B3W3Ugl6WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D3PFeK8e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IB8Ja+9G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABDD606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DABDD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D3PFeK8e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IB8Ja+9G
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a6nN3273184
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 10:20:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7olu65qBLkQLXkL1tSV8OcVx8k31zgu6+H60auAsOTA=; b=D3PFeK8eLHm0d8T4
	6OpQ2cZ/zigaM/OOboyrXvMD4q/IMRFi61rmRoYL8s1/7/FmYQZyhXux+rly1gJe
	YKvwsAQa+kl5myhqu/Bzu3UOx8pofkPRDYB9iJL1L2vaw4BqCyRR9ojJGiGiPg7J
	cIHBMZNvXLwZi+YVmUBMGoKwyUyLrtpHWY4Y5DwrLDLQOK5UHmuN4bqnR4umTsZt
	ihFPg0VRy4OwSCS7Q7H4uy0zRv3bLQgERM4wIlw2nObcgftoeA8jBQtT/pxukl/N
	EXYoSrUXbn1/m3cCxglMx4YuwAFgxVOpqOL46MokBaBqeRuGlO64+qYIYA0GTIf5
	Nux+cA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9aa0k5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 10:20:56 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536540909e5so1791931cf.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 02:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796811656; x=1797416456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7olu65qBLkQLXkL1tSV8OcVx8k31zgu6+H60auAsOTA=;
        b=IB8Ja+9GZvA1J/50xouqTin1/djaP6/vgdQzxYBDvRUhY9ogBaeItuZoq86N+yLaKk
         95+KbqSUG8RCtN2MnhaLPSRU/JpS88E5B6Nssv0spya29oYRDUH3HquNt6/45giBjVHe
         Zle/HXyjbiP+cNY5IJlBZ3sCtJ9gnNOXP9MFsZhl5KmbUNgkRnppv6yanMDB1oa2ovkr
         3NY+5C9casbx/6KSlRb7osYbCXbzbahuSSK2jWnwWAB5a9pb+Ex2eO7vlgAhE2Zu7KXd
         6feItoh/6NufhejGxb5K0U9kTFN7wdClCD4TTFh/Rnt0RfBm5y5ubMjdI3+bIkfqpymU
         Ro9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811656; x=1797416456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7olu65qBLkQLXkL1tSV8OcVx8k31zgu6+H60auAsOTA=;
        b=gbdlb63GB6JtZOycSpHvbJIajrV4ioOqXxmvH4mzbcUICgTamacM4b7iufk+VQrxEI
         iz0MhE/T4cvajGkqKjgU2dBfEfDZxGowS5+HoL0Qbh9j3aBj87Rp0261YANzhRM7fxVI
         hVrSNvHWQMF6ZNLA9ROcVqx3/vrNwbs9M/vfs/LK4lgL/h5tbb+HD7nUd3MX/RzhU9K9
         edd2NTK22n4bHeJj30z7FFQO5OzJRBQElaCXPYdsGt5TlI6Ar7d80v4lGeXSN/nz68xu
         DhdHNFmn3hg2SZC71+KJFTYmn/JswJI66E1zT2u06afrHQLTeLRl7zSCR97Py+MoZmeF
         rlfA==
X-Forwarded-Encrypted: i=1; AL+hErFqYHt42AWmjroUEZRe7SPcXVMunboes8h/QPVPq1OItmP4EX2QTspBsU21YfEdu3D5GiZisSw2umPt@vger.kernel.org
X-Gm-Message-State: APuU4Z9yxgcUCwkw2J8y5EhMlVLb57bRVPwInlvA0GxaSLFYHwDUTeP0
	PNBVJhh2jy0OO3VaJqPru9VLN/793XTfEueRdZvu9PPcVLnuv17nEAsatFFncFlW8vkjRwbAwTo
	SW4YhohRgUGHjqHmEEIqo3NF42gYF0ffWMlWtiaZkrVN4JlV9c4FoyRUhF+jJB53t
X-Gm-Gg: AZFdTZeTAbmE05QetCDNs9Ur14MOyHA79lVjhGllcpeuqxu1i4B32YueAQTGpCYnvaS
	Q7fU3pCKK2hIvuUSvd+5KeDo6KtU1cfgR/KlIfuOmnsj3Qe6s5xOwUl8btkCK4+EdenwFbW/6kX
	j4tCnOrEzio3LT5pH2t7vdqFzLC4FJkILcSFMPSRy8L5zbcbmVOGOpl5QtIZf/5K6fjhUyipskU
	1MF0xMuN3QoxBGfXqrgtWE4r4DG/psJRHgCUgrE8HTkeqGsnx+ukVnqX97l81tm0MVhT+ogc2K5
	+6Pzt55btJ8jm2aF3iIxBYPKXtU2qjYpl7RJ1jXDw4iop84fPmiAg4X3sKSg+ThLrgfVXDk2+jb
	aRf9OaG8T4IL1l6CUZkPJVsNnUG328g+EyrUrtB26CkNj+3oC0QJMXSYuNhvGsOf6mYZaKQ==
X-Received: by 2002:a05:622a:e3da:10b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55e850a4296mr8708731cf.5.1796811656002;
        Wed, 09 Dec 2026 02:20:56 -0800 (PST)
X-Received: by 2002:a05:622a:e3da:10b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55e850a4296mr8708471cf.5.1796811655636;
        Wed, 09 Dec 2026 02:20:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798321bsm67901166b.2.2026.12.09.02.20.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:20:54 -0800 (PST)
Message-ID: <d05c2aa8-4a3a-4b3a-a50b-ecb6c807fedf@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:20:52 +0100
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
Subject: Re: [PATCH v11 2/5] usb: misc: qcom_eud: add per-path role switch
 support
To: Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        Peter Chen <peter.chen@kernel.org>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
References: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
 <20261207044129.1730979-3-elson.serrao@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207044129.1730979-3-elson.serrao@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b192b88 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MMmcJe5R2ypCNwiyceQA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: MK7bn4fcjAe8939aDta_-OsjuSdeqaaw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfXyZCrS63siNGg
 ZgP/LY1VavU6ZNHJrLnZIlnZpD3p3xLxyYkduXnVFFXNakNxf/0Gp6/sb55ULouC43tIfaBycl5
 Bn4NAqDoPcKvRlmGw6+4adQDHLwC6+oYTg2gKc8s7wyCAXQ8UnYVlqOV5qQbNHDdpiXZJBYWw0K
 BzFJIK4c4ks4yLSmIHQ4e5GnfzWtri0AcE8oCaPIN7c/5EwVXM5VmgLr8Ep+GIR2jckVNjBy8uV
 OGnyQpyvgh20USwHO7SgDb1XahXBFvn2QatC8/4JAkSchY3GPx+dhrcUyjgVxwg+O5qEGrF4YQy
 2lBtPLFGGfyhGxl1CCCWADoFe7nr52Ha3dcnZa53feSSTCddvaXl1aHBV9sBoOF/30K3GCJc1iY
 gH9PxiSj01ff43NkVxi63wX4lSgGkIiC5dkfHbrUU//UQ2lJE4kBrkxnkIWarKHHmgrv/jp98ES
 DRajYdLcDfbGu2z5hEw==
X-Proofpoint-GUID: MK7bn4fcjAe8939aDta_-OsjuSdeqaaw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX0CC8GdstS10N
 6x1a7TIunlOCY/AKaVBguJopezUNF8+h0n+Dc88SN5hIQoLUWhzbx2UF+Je3NcwJVMoaiSJkAp+
 DTrT31N5/yMteVbz4v5moDN8TXMfqvY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090038

On 12/7/26 5:41 AM, Elson Serrao wrote:
> The EUD hardware can support multiple High-Speed USB paths, each connected
> to different USB controllers. The current implementation uses a single
> chip-level role switch, which cannot properly handle multi-path
> configurations where each path needs independent role management. Since
> EUD is physically present between the USB connector and the controller,
> it should also relay the role change requests from the connector.
> 
> Restructure the driver to support per-path role switches and remove the
> chip-level role switch. Additionally, as EUD need not modify the USB
> role upon enabling, remove the unnecessary role switch call from
> enable_eud().
> 
> Reviewed-by: Peter Chen <peter.chen@kernel.org>
> Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
