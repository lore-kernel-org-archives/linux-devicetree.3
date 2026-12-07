Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648826;
	b=UJ0CTdOsNPD/WadjeqWw1N18VU81Eh45tLYzuL+omcJsi6yux1vNujIiIVg+cx53508O
	 gArBtUd9sToGKGyujM1Et4aomUo8fkrI1tgKoZbUDlhQjPvKgLdchm8MHaEZtN2/ZMMow
	 sd1placj/kKizkX2vXAwc5YqPGGPbyHYUKSmUBRaMMNVjtbKVjBcfbt0pj1N7E3ykPW8p
	 U041UWAukVB73VE0Z7vcbwT3zm2kvB85oPGfBvNn4uhZZTb6hqH80JPq3ffC0J5fCFIm/
	 tghervYhu5kRwbmgn+E0zUTGxGA9OzZK82OFFcj2FcjnPSfxvOM+Ei5rm4UzjvLjEGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648826;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4qAOo2x090p4Wl4jxhZJwO4pvl9AyC5+vrr/6sahD+M=;
	b=gDgZZvwkZtrqtIdNuleo07agjAj5DCI3SuspPEtgz/7Rv8DuaqzAd255Eon1qYruqfsG
	 3F9dO8LdO5t1hj9JTnw/TWW7PmZYfMkxWACqgU7BNllWDF9pOvAE5YUJ75Vtu/ty5mHSS
	 dzvz01A6Z+/KGRpR1y9cZ6iTOxfa6JUrELJJIg++C98fhUWlR+iKOoAboTJNVeHHl8MdH
	 IMiHj3q83D8/Mvku+WXyByf1uleTRcVX+eox4NtxTYfymyIEdMwlZo4XYrV/laCDYUf3j
	 hxZxg9INhAaowzXOcrNnbSWgarhwHjZcNX4KdqQPn2eDi7hqKRuH8dsGYJOM6xsjOXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T+IDY1uA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yb5RXb9n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9033D606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 13:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9033D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T+IDY1uA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yb5RXb9n
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7df840454
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 13:07:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4qAOo2x090p4Wl4jxhZJwO4pvl9AyC5+vrr/6sahD+M=; b=T+IDY1uAXjR9bNB+
	u7OfR9PMRDsczPDxVGgkMYulZ+ZG8ivKLw40Gn3bqGKo7GTBGPzdu7dAgqCj61Z4
	DWehCfRomaIULcIbYm5oFflIxR02MNFutJoqeoZfeuerdypAmbhKpcZ+8igi9PCd
	mNnF1pllEEwu3JBbaCSfJPFB/Aj6B5RgfWWHlYKJXgH6MQvdFv5B/tTKuf1i2+Io
	5t6I9t8ByyCp9/fcGgrMBqWsjiNey/DxdLOMBB6BJdVhIUoRuOpY6LwFwfP0sPKG
	5wLiKk5+0Oc6IZdHpIcbIqw7XjnQQ03QxrkkhPweLVXrnv0rTwrbuAShE7GPUhFF
	47nDXw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9hpu5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 13:07:04 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so147859137.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:07:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796648823; x=1797253623; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4qAOo2x090p4Wl4jxhZJwO4pvl9AyC5+vrr/6sahD+M=;
        b=Yb5RXb9nMDwrPFR2Pq5W9n8wJFqSdlIIFJEBzHjnwj9eI8G63GVRuC0eld7JGtgK+E
         lJu6zvDa7TK1NCp6J5qPiMqAzFIn63IxZR8QCD6mTeVqA4f60XI2w4agjPuVXyaVGZ24
         HCya1IGpKLUYbIkdP6/8tmSuH/mpuQQsr0g4z2hZXrV9V7kZycMqw1ImtHVoOS071d+G
         Sz10NVWT3UBlL8j8YQbgpIiWWWdRb56Ui4cbeKqMK5FUZZSziIYpmHQJ0bGwVYWkkBrv
         TpA2cvLwiPyGspPJSB8gWWkL8192xK/o6iu6nTc726pBTdoIOhwlIo+qiafgmx524Dyf
         u0tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648823; x=1797253623;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qAOo2x090p4Wl4jxhZJwO4pvl9AyC5+vrr/6sahD+M=;
        b=mGhCoF/u8A0DTBqNJaGTXbE34FxnJTMYcnIeGkPoAPJn36kecEnSybz+cDcXKqTRo7
         f45MzQJxrbT3fou7Bq+OllLJ34O9aK8cF5+4rcrGp1PBioQGintQl7Om0ngVdxjy5Rou
         d0esJPPuETM46beXwajsawGAAj8Gnmf1A1D6M8Jf88Nhe18cJ2RllSCVmAycknUJGQAD
         wkalplaBzKaQ4zmXHa3NGAegqIeWKYC7lZoGCNKy0FdEeRXcUSugIQvS899xIMgWDEWv
         fcshCahTD7Tc18aakma6oTmzvV9XVu7eYJ14u/U6/2mp2NXDXu91l5IizCG6+5cVa3Pu
         22sA==
X-Forwarded-Encrypted: i=1; AL+hErEZIIDAubA6JAQrBeOF1Vh2KMG48EmfZbIfXRu7i0FfWD9ssKPYqGrcuzxdGvgFep1hr/3FpykSdQq0@vger.kernel.org
X-Gm-Message-State: AB4q+uEEqFtLNEfUeCFkEuLukcDVu5mRLDkhDjkqttQQ4SAVcQJaKvCs
	Lr/iLdJuhu0IdYeIazf7y3MFW5YeQkKiyrZ7zUxi0DxCORUmTdgAQ4B6Ha2NR+Vm0NAK0A35YaX
	Ce2wDwkkJzJOzx2ushTYf1LmJGnPaYVFGr1Q7w0+flVKRLu4hiTD0ez4n2YEV5xLq
X-Gm-Gg: AZFdTZeDBVv1AQgzz7ZLzBXcDNq1+vZjJIsbfPGpvGmyy3IdSQGrx1sVhMZV4nTTNEp
	X/Q6lRKHvb4CYhmHnRXXvhEGYAnO2LFsP8eGpaffPK9zT/0uTu9Sjyi4KWNM0R/pfmIyYF/Uai1
	uUxLk31PAvoSTm7K+vGjIr3f9DZAGIXi1PlcbIgt2yKtTMDOQBUyoPT1Vs1bhLeOF92aOHYEUu4
	lrdJqCVWEdFWHR8fX+M24mgGYk3H8gu3uBmdb984Mu/A2pH1+n3R9Zq47ZxzEWxNHvP2G7g9YTk
	sGyjimUrUi8soHR7WTPENnOr0bD562ulE1jTbVcfOgTUkJqJp127F+Iz/b2ezRoT3EnEUFjRloB
	J+Pl5lDDjYFYUnOp4gonlLqQK46tEt9PbbTGw85pe5jcB/x83WCPyHSeaI4rOB+JgzSathQ==
X-Received: by 2002:a05:6102:6391:20b0:7cc:174b:f7ca with SMTP id ada2fe7eead31-7daf7046078mr4976891137.0.1796648823451;
        Mon, 07 Dec 2026 05:07:03 -0800 (PST)
X-Received: by 2002:a05:6102:6391:20b0:7cc:174b:f7ca with SMTP id ada2fe7eead31-7daf7046078mr4976742137.0.1796648820992;
        Mon, 07 Dec 2026 05:07:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb3f85sm3174309a12.4.2026.12.07.05.06.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:07:00 -0800 (PST)
Message-ID: <163d9470-4503-4b12-9f2c-fd2db3bf7d57@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:06:59 +0100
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
Subject: Re: [PATCH RFC v3 2/2] arm64: dts: qcom: Add a minimal REDMI K90
 Ultra description
To: Zhang Jiaxi <Z1529105815@outlook.com>,
        "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
        "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>
References: <20261021-b4-warsaw-minimal-usb2-v3-0-9f4213ab83ef@outlook.com>
 <20261021-b4-warsaw-minimal-usb2-v3-2-9f4213ab83ef@outlook.com>
 <7056d429-5bd8-47bb-8c9a-5827be7c6279@oss.qualcomm.com>
 <warsaw-dts-v3-followup-b64b1a68818f5ff0b528@outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <warsaw-dts-v3-followup-b64b1a68818f5ff0b528@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX9/iUegKFTd9O
 Zd5XPdPZgDOr6QBvU76QGhN192h5r5I1p5qRWzNJONoOpfIyP/bRZ6rUzNdWFuyqVE+8wbtsHct
 JRWfgQM/NvpxibAqAhQcm7C1vhTA7S5u+iW0N6CVMHrZfrfksFKjZolGXP/P5yPb2fQJRmv2Vxx
 8NqQ9S0iWGN90jHz2ByN0GoJrHZD2WAEI0TyZ5T1hvZgBHT8AU3GuoTAuCvR/4/a8+ALyXodZyQ
 06tfoysUJvRc3FVRr8HhNYWY9UYGHfqGOw4WPX5DUD1vPnrcl/hjV85BFsxtETCA9dQ0s3fJ2F1
 KDQaT1N3KzdeO6NKLK1vQcKqXTFk5LUR9kunCvVIV+hsS5Zg3YLj5sJZ7Am0P9x5QpLyW4/ma0l
 ppIeUWGQprDUEm/3QNjyDvleIufB5DHV2A0r3YmSTEEQEZ3Mn0KYMG/mQYI6225+SQMf/3b00w8
 9usq2ud4jCmlIvU+ZDQ==
X-Proofpoint-ORIG-GUID: D7CKKuO8pBlRZMq2bSTmnsx9gQpcX-cj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX0jB8zp44Y3kS
 nxzX6TqI7i7cn6UXGGFqnm2e74jF/MFGZ+Z6Vp6diohesfgaBs4fYY01gRFBOTsvcZ5uW4Z8hBU
 i3KNXM8yBDA18BSk8InW1vMTjdeqOU4=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16af78 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=cNoKYFeJyS4W4/1HdvzxLidmn8o=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=vrRiYSO2ig23JJvXbSUA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: D7CKKuO8pBlRZMq2bSTmnsx9gQpcX-cj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070042

On 11/26/26 9:41 PM, Zhang Jiaxi wrote:
> Hi Konrad,
> 
> Thank you again for reviewing the v3 series.
> 
> Should I resend the series as a non-RFC v4, or is v3 already queued for merging?
> 
> Please let me know if any further changes are needed.

RFC patches are generally not merged

Konrad
