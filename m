Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302514;
	b=gepBBu4hd/F6RwxcWFaAMISHrOFS96fUqf8JRrRcDDL9okREiplDONX/N2VEw45SCJP7
	 zxvpZ+8fpxW8RdXBvxWHqvuxfhHTYoPkNuOwlQg+E6+Nsm1x6DKtkTRwk1V30LZDBKZt6
	 r5gZLUaNqXO5iN78zMfaBZirhRk9+eJwdOBfk6jWdErS/HrvjMU7X5qQ017eJfqdovzSi
	 /xr7Kloo+WvygLYpt9D4igIv12cA2Ws44RC9tDb7tLKcrAxrFB/ZekhKV5ZuGONMQZrwd
	 tOx5au+HXHjV4R7xDeZ9DJAH5OcbbTkTdnIxoOPC68RDQ1Uv71NjWPCrqBYOQLuuBhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SWSHJpXNmDjcrg6GdrkvvVV468MZ/tF/EpYef1s5jlo=;
	b=OCDb0PUmwhr6lq/SPvBfG2MTdQu3uPK/iaTxBs3t2gFfzBf5HRgBpBV5LMHGolWp9kJh
	 TLOanC6boy3SffabUtWNC1CQsl6Agv3C1lxKLgbrRfbqp+xq2iD0UEHcrFvgvv4uVQ6e4
	 75alkRKZH8al0xEWUAe9beBnSjdT1kP6MeKYZ+WsuQg7NeXo6NRDHrnn/4KIexwK4Sxyh
	 3LrjlQaTQqJOTVZIFz+FkoL0LVsBN2yds1/3TK6uUp1P2Y7iPIlCF83rGdEkytqCpw5OB
	 5vsTia9fWLh3JT1PonjrGY4ytlaD0sMMjPRaHVw8jgTyE2YJd3eSssvCRswOMHF2yhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7iJEwe6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VrK8LXUf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1D0606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED1D0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7iJEwe6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VrK8LXUf
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF0F2D23728247
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:41:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SWSHJpXNmDjcrg6GdrkvvVV4
	68MZ/tF/EpYef1s5jlo=; b=F7iJEwe6GtfkSbgHpcVmJAlJvbakoCK4IUTBjqyL
	xvJI8HRl1Lo0y5zBBvlZYbJMFCvoSvWoo0PQTd1XuXl/c0U1npwRTzeU1qcWPbRf
	Dp0Ct+8b+QJ8bvN1Y+xWutcWOzpPB8P7HcjUlmnUo3o0m7gN3BHCejqyawUwgOBq
	BFOfuPb14kWN4LO7WKFJBZoM2QcfoP8GtShjoFc68QrqNE8b0Jxty5miSVrz0ygk
	qc5bIyVoVNFEqLX5ifcyxvWPz8Ch0GKDpBSKzFxKJQGAbli7L2LG6wVWf+gco6qG
	ZqEUYEnPy+C8PHS5vSxurNUps2YgeA3wakI2xfACfjsixQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf0e2a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:41:53 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so259303eec.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 18:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797302512; x=1797907312; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SWSHJpXNmDjcrg6GdrkvvVV468MZ/tF/EpYef1s5jlo=;
        b=VrK8LXUfGZxXPBKqqIse8zMnJzEHD181kp1MVPpayDc3T8gBtvbNBBQJ4H51AwYufT
         HcJpLJa/4MmcKoVq9h0+m1jcTuD5Y+KAvRlxGgx/ravmG0oivr5k9K3+dT/cXpNaCiQy
         DbQYqyn6QAzjXR6SdU1AA1+8O1Tnc8kQTOKfYVmYQUxt//lZNcDkcbrKM+19uoqgTkx8
         HvkPIzpUk2q5r44hx2s2QvsQKHc6aXwOAnbHWhMO5shCnqtAiE7K0/etqek0Y0MGWute
         jxuW8hdtTKTgpdXWp8q4miUX4IGyUrRSP6mOStoqRWNRB6aqMUiUTy7YqmiBs+mze8Dm
         yDOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302512; x=1797907312;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SWSHJpXNmDjcrg6GdrkvvVV468MZ/tF/EpYef1s5jlo=;
        b=14Bom1F/0SYeRlApk1wtKYWHumfsCmFytPhObpffC4OWwieW8bsGzE84p5DOVKPy/Y
         7Q68RvyaMWeIP5AE43aQnu6UbSVYgAAOmDpsOZ4fY+tUyDPGnNNjmcZ1cpfmOdD5QW2j
         FYNsAJIVgXnNTrjt0znxttKr8DbAfOlsoPKIZ+ViKQt3Y3RUgfGIhuTUI8+KoGvQUAa2
         +wG9MeuxcYQIVx9IPwhT3zu4QnhLjZ7tYzmW59YlWo4/NSHEXZSW0kJU2Ll4i/72ZsQy
         WnupDP/tHIpj66UDyb8hqgiqHYSwkGtf3k3mTArV1I0xOFZOaVxOHIrjM5vYdUnOe9Bv
         msNg==
X-Forwarded-Encrypted: i=1; AL+hErF0SmI/uB2sExGVkINqnLDH3vWVaXaX2FwOiea9XCSzMKZrpMY1zb4A0E+Z7wM+QCQmMPCmcQ5LayL9@vger.kernel.org
X-Gm-Message-State: AB4q+uH3Lrb/n86RZppi05Rjggq9dv/Vzfvt+gPklPMHr5hU6U74XsRf
	AA1oE52DHUwyX9dAKyEsPXPV+tp2WIKQIO8NHgb4v4Q5BJBCviSTYTCARBvhWyf8rWksF6Bx1nn
	XCM8857XkceTOvXN6yUsTeNjxCxmWuQCSEeU8MzshMY3SFBMrlj2alMn79T4q7LUD
X-Gm-Gg: AZFdTZf+SilmK7NTZvjuNTJe/EnsLjoOV7/qk4WoUdKh/QM4rFND03yTBRD4GR8OgcY
	kZRa1KQj8RQlDetQBFWJSGpdewyYO5R7nYHMXFyaWxXLDWKAP3cWZ4Eg9XxIwMSsDy9qYOWp17Y
	T10pKVfSiRS0aAeH+NfI1vBAeSw+20lAc4LeFow6V0FG783cplduSk4L8E3g+J6wgZ2PHqV+GzY
	2COvomcyYoxEZEn46UpxrglgxNMGey+Fo8FAuU11m2F63pEncwYtBFH0OxhAofp5gm+0FFTkWh9
	xNz14rKalfO6tkO9W8fIjJGQ5XZfnB5EGjoZm8sdr1voXhAsNjcozX1n/Wwn4FW7hiv9AmqVSlS
	RaTeyrR6XBBEiE91MZGoRc7hGbzlz2N94RzjIFmEddCxYmGn8+dk19mnnQSytkHs6Gzg2pws54e
	CVmJ+XyRBduGThZ6LDVchuVOnpv2eZX3L+MKsIVsLO
X-Received: by 2002:a05:7300:4311:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38a4036a0d6mr970284eec.0.1797302512345;
        Mon, 14 Dec 2026 18:41:52 -0800 (PST)
X-Received: by 2002:a05:7300:4311:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38a4036a0d6mr970239eec.0.1797302511772;
        Mon, 14 Dec 2026 18:41:51 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3c38asm1690641eec.21.2026.12.14.18.41.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:41:51 -0800 (PST)
Date: Tue, 15 Dec 2026 10:41:42 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        tingwei.zhang@oss.qualcomm.com
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
Message-ID: <ayCo5iu8zVS-Zsf6@YUANJIEY2.ap.qualcomm.com>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
 <vctyaxifdnqnk6tm5jhepvi4nny3a2n6hofkrdm5nhiyajv2v5@dehtvxw5m2hb>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <vctyaxifdnqnk6tm5jhepvi4nny3a2n6hofkrdm5nhiyajv2v5@dehtvxw5m2hb>
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20a8f1 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=nycW31lh1GQdb0rw7E4A:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: B95Wqn_noBGwfcZBa5eHMRoDi3ARvU_M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMCBTYWx0ZWRfXykIgTO5ABPEu
 r7lq0/W+w8Udq/sZ5mcQtZnWFs8EEoMODS45r6JdugaIkJogL/3NLzlL4h280+LDZoYzlLdoHrI
 nliGdJlXHrvfDYfwpgeq+pl4+KL0dSbKBBfIP2D7uUdloIp+npKdCNJK7dwktevehrDJV9MshGJ
 x/HoRMfjHHTPALaWe8RJAJ7/SscLcLDBU4p89CUoSImZmNSKHimazlSDNmZz7zrizznaFOnfQUE
 NIyWAWhs+kKOn4d8DL47/4I+zJxG67wDYUQYLRMvOopSNWhHsH236ltEH0M6C9zGOZXKOeQ2aWq
 Y6cgnYqR0EIIJxAxurRv+5GxQ/3SBv+x8zhbU0Lxhv8anlwjzhbc3g+mtC5gixgLm13KbAkP7Iw
 6zJ3T3LePX0Nw+ERa+rA1xUKez5cN4h0Fruh2Ug5NXrveQyvumleBME6LSswyP1iVwaTDbZhfNe
 v64kwoiOSLvkQ3kGhtw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMCBTYWx0ZWRfX7tzCrI0jhyY+
 zpuWi1fgSL9CEcT7IQILqIPAO9+rYtN4m5x1Yr5D51j36FMLupfRHRPlmb02/KDyk+pOyBFF155
 janrx6DJT88pWlN9zbLLzPVGGaE4LOY=
X-Proofpoint-ORIG-GUID: B95Wqn_noBGwfcZBa5eHMRoDi3ARvU_M
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150010

On Mon, Dec 14, 2026 at 03:01:21PM +0200, Abel Vesa wrote:
> On 26-12-14 15:17:06, Yuanjie Yang wrote:
> > Add the Chrontel CH7513 eDP-to-LVDS bridge, which identifies itself
> > with the panel ID CHR 0x408c, to the list of known eDP panels so that it
> > gets the generic delays instead of the conservative defaults.
> > 
> > Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> 
> Append the EDID to the commit message, like the latest commits.

Thanks for the review. I'm going to drop this patch in v2, as
discussed with Doug in the other reply on this patch. The EDID
behind CHR 0x408c is just Chrontel's default Boot ROM image, so the
ID doesn't identify the panel behind the bridge.

Thanks,
Yuanjie


