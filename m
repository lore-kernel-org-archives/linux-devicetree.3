Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421828;
	b=2Cle4A2JyfWn5mXzIsehwV1H0PmIo9aFpwljrJTAXN9R3JGXTMCp2NGqxLYZTS0ysBkb
	 RWYB3yWNmIM4mjCPJVZFld4lrj70Q2mFZua45CfnpEND+FsHjLEwHHZ+L4vNXvOiaEfh/
	 fcQkds1lGWnJwkJThMB/pzKXjhwcmhVQ8Va8FeIN+NwvEwl99hhePkPNUgQVtfkhqUWKS
	 brVcJMQjmz+8T2O+koShr+YOfjXtX3u48ksCrzpJ/4oO5yUPVfTlJbgyw+TogBfz+vZ7/
	 ok1ogUnJZA+WtH2u/CgRrtW/43FVQVSfFWAZLjPw1OzcHLF7ThUclT5jHXeWmG4HvnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GkiqU88zSvfzww/RwppjTPhoIBHUjf/uoSXG+569aW0=;
	b=0nbUQ1yXxZAmf5z2QGH3YPd4oIDTh5+xE+ylv06Lv5QtzKBY5J3MMMvvRw4nlrxBdrDG
	 MCODUtKLu+VYny/CPqLhQx4lmyKY4i48f1i4i9cwe+dEUbczSC/GcMxcIOmYkAlqyHc/y
	 zz4ZWNABTNHkVEQUeyxfKxWsHQ2Pu0vRl8PnXxf5Jk/omb65Mhm4BzF7F8beOOHaky7TZ
	 0Ffn8fhV3Go6Pe1tPwlsyhqd1v266MzRYlxg5/yk9fGlxqiL5cJgfrZYbLc09cPiawk/T
	 7MplJnDJNUY6JGh+ttxLf7bnpk7+XHHc3mtBLrXkj/WrdD1tNzyOErfl7rOOOsk/I7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gq48VNqh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C12fQjE4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247DC606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 247DC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gq48VNqh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C12fQjE4
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEV23506337
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:50:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GkiqU88zSvfzww/RwppjTPhoIBHUjf/uoSXG+569aW0=; b=Gq48VNqh3USSayiT
	mSdKJkFFS6v9CKQRFZE7wL41AHDvNBkoeZ3MZgwCuoooEF5f4pYOrvyvArHUEgoT
	B+aRM1Ry8K7MyPNvr12g9odwD3/Hg6XLOmVadUU0O4cf3PkAyGNsrzQkrZ9An8Qj
	B6bn9G9aWLTgOc4SOc1BUMNoekM+mWoOPzpIlKhF0JD0HfzrNLxBadlGOgkRe143
	8bEn5YQxjB7f+x73L6Ipj3wI1p2xna4oeXKz/3X8YT+TyOxSOP5a9essyfkCum+y
	r7MhwGeI5K2qLO4nv9gO2cyxdvrlDTeGeTSWSHQbFqw1uo1VRNCE2cQEsu3uc6aL
	vlNyug==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7tse2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:50:26 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ea8072fc6so1390281cf.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421826; x=1798026626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GkiqU88zSvfzww/RwppjTPhoIBHUjf/uoSXG+569aW0=;
        b=C12fQjE4sUxMMe/4kNYC/ksItPeZ8k55smg+xo84r+p1tmUvq1eveKVP2qHHnSOiAF
         o3sDiWVTPyrYOuI3P9fQwQeZXII3WSiajRLggv7cOr6IyYVlAtzO839XE/4LRpf19ojc
         bmsIMWr6z2ciEtzGpOJ84dAfadrKpTSxvA747YNEFQeMuSA2Tx8g/uiAC/5SlzH/Ghaz
         xzLWO7zLt0AYq55y2Dd/EDjwmh3me7RQRH6xyzY4XQd/Ym3hN0+zjXVW4qgshwCu0Jda
         IDDxEie2ViM5mv8s4phODz3G/k5muRD8q+DR6V5NfgKQVmOXof49rmXA0MDhHsYTrdnz
         Rorg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421826; x=1798026626;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GkiqU88zSvfzww/RwppjTPhoIBHUjf/uoSXG+569aW0=;
        b=s499PmVi+s+Nc0utJbBsW40wiTz9tEaIiKD8GBjZAdQC2GPLgBDmOcHbqA7iZkmpAE
         g+i8eMIBHmb0yUB3gGev/EZ3d18eKhu+mbpmslXp//Pi2UouuZ6xT74da0M/SM+bKz9O
         41ln2OqumOMNSNMmttH3u7qPQIix6VQh3x3i3fMs0rxitHMHrMxUXlirEB6IUDiHA5fc
         L4+Qct0g5pfj+lJd6u6nsZ2zvQmT1NKYweSxN5fU/OPIqURlJQCtVHtUgJCaDyWCifwR
         7d/7Bfmo1+PQnZMI9j7Dr10IEui2mBux10iqur5XTKLuHBKg4YR0nAVrDQLdm+kHV/E+
         XNSQ==
X-Forwarded-Encrypted: i=1; AL+hErHRO7+xbOYVcqCJ028lYfCk7ttvt1YRKlyDiWYZ3RNjBN2269Sy4J2ADntFofbWntew9Sy+mAGmkHZr@vger.kernel.org
X-Gm-Message-State: AB4q+uEbNa0vYDhw9HOMY9wfT0z7IzeNI1xUKzIgl5GdFh+2uo8KyNII
	jxKbAdUQvQT2fXrZCBnkYXfYCCvy5q73xLij9hSb8D4oJxJ2KscJ2XI3OTS6IzeiTBskICAQMmo
	ivJQ9+2M81WOwHLixDVGIjwAdzU3NkXjtCIyJBeAfmiSMsmUrlgIYDVm/2Qbkdxpn
X-Gm-Gg: AZFdTZfpeGZNxAsTQ818HFbV4vjMktOpK80L7yzsrxDeDOcWhrCwm+tXD5hKxPAllI5
	JwTEuWtHxIsSX2yXKRFf+BE+v07RyB/015iaPhnxVAShI3mJahqisEv1+1/5ilkXrz9Vy7bK3OG
	91ZkIAqs+g9n2SW/wR+Jf7vQBl6+sdcmtXpv/nAWsDlgIbFuWDWNpTNzqTkEwhpBfwrVKmw8acw
	YkqCMM9i2V3QDaj0+z8A+2wYfoNBLSm5WNcEI0+limUaUYb0rKNl9O/4zsgtpAZ5h98DQ+k82jI
	Q7gxCfc7UwKYDmyZQpvLViwMFS8PetNwv5yfcZw7QaSVOM1Jbvtz0C7n6H66c6c/KqyEdx/qDqw
	mnHXJuj2AxYcuWWb7tZnU0fSlVCrYRYFDhqmP1iIHoxd5Hpf4vLZD867FZsMN/h9sW28rcxjmRs
	q2XPKhaQ==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr45441381cf.0.1797421826261;
        Wed, 16 Dec 2026 03:50:26 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr45440841cf.0.1797421825594;
        Wed, 16 Dec 2026 03:50:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1b4esm71780166b.43.2026.12.16.03.50.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:50:24 -0800 (PST)
Message-ID: <f13ada18-ddbb-4135-8dab-b1653004a7ba@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:50:23 +0100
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
Subject: Re: [PATCH 2/3] platform: arm64: Add a driver for the EC of the ASUS
 Zenbook A14 UX3407QA
To: serdeliuk@yahoo.com, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261216-b4-asus-hamoa-ec-v1-0-54a0ac6944de@yahoo.com>
 <20261216-b4-asus-hamoa-ec-v1-2-54a0ac6944de@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-b4-asus-hamoa-ec-v1-2-54a0ac6944de@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX2+zJ7K0yo5/I
 P7t0/o8GcnkMX5HgTs+rFVrfsbJKea6BlZcUFBw1OhDLLJp+elgsLsdyEZ4r9s0Cv0TlsbG4Km3
 NOs9sG0IIpIoG3lLtfqJngqOVdlSTfArzSu5/TUvGLS5t2ukLN3tIsEDyEmg0pA7sXXdYFSfk2+
 lBIPBcM8tGUV6Fnf+WSmwKd+TiYf9dqml23bOyKmcnbJVuYyR+3ctelA9+aAG63Mx3bTkBdN+Us
 H81yBYOsXW5ILzgcfjQGEY+VVWvxSRwbkC64AEQwBdb3p93bMqKGoMkFn7p0g2ac0CN0GgseN0C
 652AQNn7WBVbMi45fy0tfFDj+DvZfHJIR7ob6pLqcIYf9ZPSVQD92kd6jepuA7lFzj1GFJEw0w7
 mMYtP8yAaFL3FWmaqTrrzadMCdVo6I6ea2ioMpN2nlm7XI24ApmE5MrCZLOJmp9AQOKvqhsTvHu
 YumFpqR26zmztYBwd0Q==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b227b02 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=PwCngG6mf6fvt25k:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=CjxXgO3LAAAA:8 a=FqPoy-119Wrno91gxCsA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfXzbK9UncDBBXX
 REktIm84BIHC8BDWlyblfYYdWXR8B52AnpVWJovI9iV1s3vrlxtwimBHe7m8evIVSoER+1QJGDu
 DMIwjc/1hTZb0VFYyI2xJBujP02KZvM=
X-Proofpoint-ORIG-GUID: LM5yD-EM3N5nK8DoGQkgTvctIiHQUqrj
X-Proofpoint-GUID: LM5yD-EM3N5nK8DoGQkgTvctIiHQUqrj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046

On 12/16/26 12:37 PM, Alexandru Marc Serdeliuc via B4 Relay wrote:
> From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
> 
> The Zenbook A14 with a Snapdragon X1 (UX3407QA) has an ITE embedded
> controller with ASUS firmware at 0x5b. It is the same custom ASUS
> interface that asus-glymur-ec uses on the Snapdragon X2 models, but the
> Qualcomm derived interface at 0x76 is missing. Its version, event, RAM
> and temperature reads return 0xff or wrong values on this machine, so
> asus-glymur-ec cannot be used.

Did you throw a clanker at the DSDT? The Hamoa ECs generally need
a temperature *input* from the OS as they don't have a side channel
(unless the manufacturer only relies on an external thermistor..)

Konrad
