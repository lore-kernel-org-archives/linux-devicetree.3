Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848795;
	b=ik3VatYuu/WAm+rsE2OAFvRiCgKbTwRsIC8B1NqZANigAUy77RKmWigXdqcQqN4SXNTd
	 5LO+POj166pZ2vSDyG4g9t/TAaSU88NeoGiAiw3QqlfUKK0171xLO8dqklMAyCBTemYEd
	 69DQz0HsHj0umuMc1foFE1TfVo8JVo7/QejJMvf5wpSROxemmjUBkqUbiHnxqpnQ9/Y12
	 FICSsW5fXaZtFYchpKeaBnK5MrPOwAWqSLK6kyKBrVQhvBC2lks3iLdljKk638aHzEsTi
	 f29ASutqvcaanBwZeqfyUqVkPfjOgQgplycMSlsKQ/L9gLa0DIWi+Mfk4x8wPiV+LTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VVe52AupLaGQB+5uQ1R9Mwz3DIeII/5JFPQnFR5ysTA=;
	b=SusuhCiZiVqV/WppjfEkcQKmiIgzE++h7TF3/3fXtGSgxBEeGWctwUwbIlE85Z660Tup
	 4BqZ+0CA14Lvb3u9kllA4jcsDrDijYEbiglH65KkyKPZhf61I9lFEurfOAyrz1G1TV8uZ
	 RkPNZ3sUXgoZcRBdXhuxmMuHwzSX/EGZy6CEvZjxzePkO23lYIE6bbs4taaP9F0Y2Ne9N
	 LiucQ2dN2mmDBKECDsnffZfLBe+SH+Wp0ldb/tWONjxHsQobVVSDizutVZ4HNfjPKB16C
	 ZKcfwT1yz02r5piOE6f2/DnbiCsjIMeNPLQW/L+4cECFCxjIgrN+G6Nu1qOZIHC43Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGIO3bed;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="A/bEXSoA";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E583D606A337
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E583D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGIO3bed;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A/bEXSoA
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9oAiM1059605
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:26:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VVe52AupLaGQB+5uQ1R9Mwz3DIeII/5JFPQnFR5ysTA=; b=KGIO3bedx50d7QkW
	lOhct4MmET+yy0BxR9DFJ5vUG4a1LyjTMka48UxC56ddPOn+ktqXYYi7PvNZcvwl
	4o9uCQzuXU1pDDPb5vZ3ARnAQsYFbifgPTNLCbUOFgIFgQor4xnSkzrP4ccTSqLt
	5iuVjBNmCJKIuzMKmvFpfSaNbwPMEtlURiH6e3PhDYY+Yw1hSW8i1JodpsNmLIcN
	V5OFWfZRTkn18flBfjetBWUt6wFCmt77uslEEAG8kn0HNQ3RByeTmTS5U+WuIalT
	rjIHQv9nO4Mn6wTJznlCnhoebmWWrGltJ8qlVxBHWvxoWF0Kd175mu6Bzjzr21ec
	B55jKw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx8c9d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:26:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9524f783ab3so55547585a.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 02:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848792; x=1798453592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VVe52AupLaGQB+5uQ1R9Mwz3DIeII/5JFPQnFR5ysTA=;
        b=A/bEXSoARk/hgyTGyGtSbaW6jjLqt8jHbUBcfK7VN5qP0osW5GUTqm/0J+HfBOHzkZ
         sC+068ut3aEBV6UwuojHjsUBFBrqklWE7eY/kSaerX0lnGO9CPaai1pwY9pU0W/HCiF8
         HWxb/LUiDx018urgPBtePSZqs/moGIhsyb06mrzhuJ60SF/Fh9QfuAbt6jtZY9dbcEq+
         ZW1IDMhLxXMVvBlevpvdwKn5tYtjKTbCpLTnFZFwyonHrHNHQHRUfvV29WM5Y6r58Dyv
         WIMNIAWwavOHKIn6NYJ35QRFeBQWntS3NzarYKb1oWXx9LXMihePeRTyLvU7VtBlUkdb
         jffQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848792; x=1798453592;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVe52AupLaGQB+5uQ1R9Mwz3DIeII/5JFPQnFR5ysTA=;
        b=WSY+HtJXCjja04MaP8EOrRcPqATnSybHdIeg/oQcDbevYr+vtoUuWiT9pqs/LZWJTS
         PiZmTtv7KHLEaD7TYQB2y7bKjhcJLD2IwaQg+mv4h5zM0f+eBnAU6T9CSvV6l9Q9jSf+
         3duY/IlinHrxiBqcsDtF15JaqKEiU+i/hRkL0DKs+8XmEF0K+C3Jc/axK2YIJHuLj5DZ
         sl4cdnGT4o+9sFRlzILgOd0velSjtmShpT/gLYT4YFb07jXyHo7wtvLs/P1owZ7qpC+T
         EeRf48pb99Acna2S+cn0HbeNOuB8WgAAZcmc8Hxw63jcAxuvMjYfM4s7uwPJ+F58UUx4
         +V5A==
X-Forwarded-Encrypted: i=1; AL+hErGHK9lBz6wUl8jhC7YwsWHawDQRwPBYNkZoY/vef9sDA9CMd5dy/yHst0HG8OKawh2riOx1Fwrz+f17@vger.kernel.org
X-Gm-Message-State: AB4q+uH+RZMgrFMS0WZd2z2SHTvzVMK/CmnUqzUxR+mKYRVWBcZMOnaS
	Ju+Vyi5rhxtai/j/z7XC3/4rDROKKmeEJ6O+8xNB4ch0bXPIa8rquHhYQ8ecs70AmXMtWlbbWjA
	a5CCZqkZeY7sElpJD80hisDONiNG7C9/8UataXjEoGDK05TsOUxw6R6fJrqmZqZzF
X-Gm-Gg: AZFdTZft07vgKcmdTHJWXV/1zVRP+4AVTjO12722Uph57nn9Ed7s/GRL7EfXMPi2aRF
	iVjtx/TjsP068X2EC4/q8i+b6fkG5B9T5rnTJ4SUi/aIh8mmNVXZq8KaEKHXFDyglNOOIf4FNy3
	72dZ5tr03jLw0/adsGlMwuPoQUtwSHosaQuVwrIfh4lMAG8z2TQ+THgBzcpTSwqGnQYuZ0CioO6
	/bkzI+JvZcER/7/UFynKEkr3VpA0Q8H1fl9GIbQvdQfzcqpqTDH5/DEM9Rl6wZvehq8pj5CT5SJ
	X7CEgLZ0JYawNDS+nKwP09M/yMJDgyCH5XNUnunpv8rZ6QRJiBPNfq3e0VvZ2/TbWOckRYDyzEV
	c8fP/1qnnyGBpaLm4eS8oRusE8I1DrkmqmAQjZDM8JVvO8feWWFD/ZCkJXhZFAWOjdKhENa3nqM
	ACTj0LtQ==
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id d75a77b69052e-56088b6d590mr6206331cf.5.1797848792262;
        Mon, 21 Dec 2026 02:26:32 -0800 (PST)
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id d75a77b69052e-56088b6d590mr6205921cf.5.1797848791828;
        Mon, 21 Dec 2026 02:26:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1c41a565bsm200789a12.21.2026.12.21.02.26.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:26:30 -0800 (PST)
Message-ID: <4fbdb567-d311-4518-9a3f-5190ef74b3a0@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:26:27 +0100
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
Subject: Re: [PATCH v2 8/9] arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-8-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-8-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfXwA4cldbZ5mpJ
 ORW9xITbdqmhTvbFB43sxREhgIPwP3m5ct3swpgG71gPUsKcVfyO8P25RqLhyAtL/GGGAdaqALv
 qwNYVKsbWHcwGXrRIikP1wfLsBtQ15U=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28feda cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=2ve781vBmJNEIDZuEWsA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: 9WXbScb0t75EBtTZtWyA3_kbUhj-lyD8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX6wlHN4rfrHda
 bz8PuuChcLClNHBMtYaZqVasXo8Hr0wf5LVLXR3FYCkhDq+aFAok9yJggW1seCB0GMXMn2Ny6lM
 7vEmphxpFG6vwCPFvGkQOrEEjUfRXye2JiLk5k1TB++jgXApaMUc0HujH1M7ExuJJhZpCgFQD+H
 jZPV1qLFmwrpuCItIABbEbhSswrzoLjGA7pBaGpl1wzQDNQzNAEeT76aAQEXP9hFYKaoxr+FWoa
 f+pbvbriJUeky619bSK4o5e/qOBJMKcKWqj4ZUHHLl9billQsveDpyM29ba/P7RqvSOXEW9ickR
 FunZJbmP2vLXPFNs9IkELbgK73ch6t9HzL53CRmIOX53W3SIiEA8xryzjkEj7aziKZiiuztchQ6
 hJAkEg/vxaxq5d3LqPbpiaXwfEaFDl9FHn6Rk6DVHaM3nlBQY4iltcRpyK2FhagfWeclLW09xOI
 EoAvS0NVuOpi0PT7Nvg==
X-Proofpoint-ORIG-GUID: 9WXbScb0t75EBtTZtWyA3_kbUhj-lyD8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210027

On 12/19/26 12:14 PM, Dmitry Baryshkov wrote:
> The video core clock tops out at 490 MHz instead of 520 MHz while
> decoding 4K streams: the mmcc node assigns 980 MHz to MMPLL3, the rate
> used on early (v2) MSM8996 silicon which was never used in the
> commercial products. Both the video clock frequency table of the MMCC
> driver and the venus OPP table assume the 1040 MHz the PLL runs at on v3
> and MSM8996 Pro silicon. The 520 MHz and 346.67 MHz video rates are
> MMPLL3 divided by 2 and 3, so both come out lower than the rates the
> voltage corners are voted for.
> 
> Assign 1040 MHz to MMPLL3. Its only consumers are the video core and
> subcore clocks.
> 
> Fixes: 4558e9b31909 ("arm64: dts: Add msm8996 SoC and MTP board support")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
