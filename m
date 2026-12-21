Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889922;
	b=rwiOUJ1XkvF9eGyi80OqQ9rZJS45iBIMhsT1NR4an7Ud29Q9MbzgQSkSq/m3gBKH8P4v
	 /8OQ90Z1B36fI4x00KbL+ERtuXcNZJAQtmj2OgwUj48+sYFKgA0pBgGJmXwxc8nmwlFSX
	 T3GPW27KSDffxDpV4ll/0PlHV/Irxbl8GMxdCljjFVjha45B9p+7kdIiciBrTKiwpToVL
	 LYNc6wwrDKE1fFUEVqIkK4BH5tLu+IXV6UQ+zq1IoOo0neSewepQ1PqQuiMLY1aIxlhBf
	 YJkBIsArZphzRqv4hpRnO6+od2TfTbCnHrcWyA0t6pOeWWqU34tKZ83CoMYQEZQDzvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889922;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9oDD95rCV7BhhlpY3/okFe9W+sovWb6NlkmmAuJr4Kc=;
	b=BgMTj9tT2eNYMJzrkDqCSLQIgq3fTFtXLKOYLOgeTnw1SYQVZglt2f6NBy/k/u/plx3c
	 n+PrfRBiBrIU5ZM8MUpHG+q3tWzwKuc0TlytNnlk6WcyFrwWBRpkbHPm+QTOSbkeu1XJS
	 V5KDFFzaBcvCQeJ/fI1cg4eUi4Z2z3xBLad4KEbypmRf+p4xaAHdh9vcvTguomkQoIu36
	 KPSPa5vFDpdGQfkP9tAd8PxrYJCxSMvVMPTug19MOVS8DdPrmuK65G6KMIo280gGs7sXl
	 5FrRX2/80SlHknkqYcq+fd0Kpq3XK15V9qXXBl7M67wpd9+cCd/q8KTH/ZbUMCD7u3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDoCBZXI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z94JVye1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E1C606A33D
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 21:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E1C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDoCBZXI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z94JVye1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLJcC9k3454943
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 21:52:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9oDD95rCV7BhhlpY3/okFe9W+sovWb6NlkmmAuJr4Kc=; b=NDoCBZXItUZzmQEa
	Zh7eZ+lUJaaTloYO1NyLfmJd9aC2/VPftCyCHLpdvFEBSYiPs/bEkx4Elpecmr4/
	KhF0yWz9nd7/QcVhg+eTgq1IOn9MVrVDb7XxMNeIa2U++ImWubIxctJJajtwle5d
	SUL31UJPIkk5VCLWp1k6HCVIcni/4EH5ejsxLbHDtmR4ndVRMDZF3PG6aJOg1RIl
	tWAsdF7kb0WYqrD85zuJJczItPTfmsNxTdk+E4VcvR5cbHfyUaTQClK96jCdF4fH
	r5+rfVqlJczGjCCO7JCx4o4lm7pXZQIfAXg+fuw9CyiWbMA7G9ntYshHj5Lp7PAG
	SWHU4g==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0u8jw2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 21:52:01 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b7c13ed6a6so2351307b3.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797889921; x=1798494721; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9oDD95rCV7BhhlpY3/okFe9W+sovWb6NlkmmAuJr4Kc=;
        b=Z94JVye18UeBJAiLmYgl92ePvEw6KUcbsRvdfixNSftG7unW6URANw60n0RkotDyVr
         KoTuZj7EKuxrqAc18hPtLUhlP87F5kJkDALhx5bFpT0gmfqOQiRXLdnKj/nEJJq3Br2B
         zxeQbLWAy0uGjUAxIZR/S/VyMBPLYxBN/bkdA7cDePGOCs53XnS5QrVjUBq8McRdxxTh
         9d3/J5LrZjZatufUDoWMYEPxgf9yGOxMJQU9fxKhubIxf1pEVcZhavHMWsn3b3EXvQUe
         wqJP43F6RnuURSIWCSBfLORr2QWZdS6PpikPMDcIVk34YXqhZYXCLgsM9APTRaqgHj0V
         bu8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889921; x=1798494721;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9oDD95rCV7BhhlpY3/okFe9W+sovWb6NlkmmAuJr4Kc=;
        b=fm8nVTiE9Ljv38No33mgiWw7pfhg7oauWGTW4/ugqV1UX0T7Z0AI68aDS/uqghzEDv
         x00lBnDcBikFupGBI33OI2sDeS2kg4DxeesS57eTfO71PqFL8a0kSeeEFszCy6WQi+9m
         PgfS6i+OU0hI957NI/7ILEWc7mqUvRtrq9Po/Sea6q5pyN26kkvdsbagohwnRyVFJu1c
         +6qCMDj/B/5ud6w+4KZXuxG7FKueRPtCNVxNvYY+hW4OVSmtteXEXEhQojtLDmfjZZgo
         rFdkrO4YaxlEncUmA40p7sHiCTTiVrvrsI8vgp+zKo4jsWN4l6pPDi2nB9MdwCUnB6wn
         23Bg==
X-Forwarded-Encrypted: i=1; AL+hErE5Lx2bylrf6BUQWt2zmr/nQX4prCq9p5nUcRXFIxoO3QFes7k08lG0A+KyaZEw+gahPHqIdPSyUit5@vger.kernel.org
X-Gm-Message-State: AB4q+uFsHdBJtFYyA4wgPK0U8rEFNBVO0Bh3wgUXPs4yfmW3mtn2wazB
	69KiXKM2iw4EDJnnRh7gWHTd/ov2/E6/D1BN+9lMpRLgTICNFmWH1E4RTr63mDgy/yZHbo1u5L4
	fC7SpMzj2YJikKXLQPb6QUmZNLjcZU1WXhi9pXYC7VN/mp2y79CI/fQPUmqlr000a
X-Gm-Gg: AZFdTZdTIQeHzpdvgR5oqCBzybfd3ZYGqvGT9lIcYrXgJtyABdBM0vmPOjMzEEiWOJf
	N98XtgJMoaqWN43ejAAz+R686NuLSNdezer4ipGu4rYrXrURVsNBWqCmqgIqOW3FUoForo9Sy1E
	7JTIaZDbhNjVh5RANKdIXKLT+wU6egUhNmB0PUvNPjjA6OsCuAxTXY7rf7AjKkXTaqDiuiZ6C5k
	GysRY6ySe9j9Gz408ndKQRGrU2hSBt7xZb9VBiEc/6eh8lEO0F5olXENNbTG9KoF9Ty0G+kHN7+
	vCAWF+okcdQqTNC3DmFhDZAwQX51+Z2vMhg2OXuJ0KctVmgkGM7CI261vJK287TDs+p7rtMtR+/
	OwD4eY6w3/B6nQ6haxT2i2LaJF7+goppqpDkRI+qRNqaNsSZgGcWAhIgUSAamTlUBVv3CvfdYPC
	5JEgQZ93qz49xKZVkapbU7SLCVw0XrBlBT74jzJBnAOXyOzlR/Er01eRw=
X-Received: by 2002:a05:690c:61c2:b0:8b0:a01e:2ce2 with SMTP id 00721157ae682-8b911a3d3a3mr5083977b3.15.1797889920499;
        Mon, 21 Dec 2026 13:52:00 -0800 (PST)
X-Received: by 2002:a05:690c:61c2:b0:8b0:a01e:2ce2 with SMTP id 00721157ae682-8b911a3d3a3mr5083777b3.15.1797889919962;
        Mon, 21 Dec 2026 13:51:59 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2efcbc0sm38723327b3.37.2026.12.21.13.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:51:59 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
In-Reply-To: <c6dd0eca-3a18-42c4-a9ed-9cf01b13ff33@linaro.org>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
 <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
 <c6dd0eca-3a18-42c4-a9ed-9cf01b13ff33@linaro.org>
Date: Mon, 21 Dec 2026 21:51:58 -0000
Message-ID: <179788991804.65743.408417373610376177@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-ORIG-GUID: KXySorV8VnjKhzTqB1C9OOq8lkCueDaF
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b299f81 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=6jbKIeu7AAAA:8 a=BdbA_NT-rPZY5Amr7QoA:9
 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22 a=cvBusfyB2V15izCimMoJ:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA1NCBTYWx0ZWRfX5eaGcW/jFSvw
 iOOraRkB4XPyniTeuI3B+B+YSzyBWBUjbMjb+w9086+HgWUD6AJHGma98+3ujB9p5EjSvsMOc9H
 J4YQz2BqYTdj6a3X9DpM6mjVm5dxdOU=
X-Proofpoint-GUID: KXySorV8VnjKhzTqB1C9OOq8lkCueDaF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA1NCBTYWx0ZWRfX2avCExpDwk9j
 9IwN0TRSYroVNxe+NJzbSVQnzC4zN9Dc1f8ElcU5HDYrM2thlpW6vtVRVKaKn6QlpaWvzgr3HFq
 tJFkYi24vbk9PiFi/Razemmmw5KHSeDbg0Arjdnuau9kQkdUfT974WXi1uz8Iu4VytvaWnOY/PD
 rpPdAf89LQruGZZ5wZQ+rjU04CHod9A0GNfh6Fd2N1XhJToX/ZLx6IFJqIwGDN7LJJ3fXyuwQ2B
 XIV2fQdehPCXmrp85wQXAZ+YIQtA8KF9DPZfqAa/sbt+JnNv1aHwcvsBxeX66Nulu4JsOR4/m9v
 I1f5ek/HYoaiLUjuDGstMD5KKXHsSosTMXzFtrPUTUkfwB0LoIL3lo4BoRh3oiMshbpdUiWcYz1
 CR+HEsU9uYUypQdMU1gwAWhqPF4/K9cOiHl5UAQG4FYlc9ZlVVifSw7KmI6+8hKksLjoPuZZl3j
 cFvnWzrsLU73Xbjawpg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210054

On Sat, Dec 19, 2026 at 10:19:44PM +0200, Vladimir Zapolskiy wrote:
> This is a well known problem, the working solutions has been already
> presented with no further progress or discussion:
>
> https://lore.kernel.org/linux-clk/20260331140142.892579-1-vladimir.zapolskiy@linaro.org/

Ah, I missed that series, thanks for the pointer. Yeah, that's the same
thing I'm hitting on the Hawi MTP [1].

> Like in the series add ".cc_gdsc = &cam_cc_titan_top_gdsc," to the wanted
> camera clock controller.

I gave it a try and it does fix the resume. The catch on Hawi is that
the MCLKs live in cambistmclkcc while the GDSC is in camcc, so I could
only add it in camcc-hawi.c, and then TITAN_TOP just stays on even when
the sensor is idle [2].

What worked better here was giving cambistmclkcc the TITAN_TOP GDSC as
another power domain in the DT. The sensor resumes fine and TITAN_TOP
goes back off when it's idle [3]. Does that sound reasonable to you for
Hawi, or would you rather handle it in the clock driver?

Tyler

[1] https://lava.infra.foundries.io/scheduler/job/733604#L2057
[2] https://lava.infra.foundries.io/scheduler/job/733602#L2026
[3] https://lava.infra.foundries.io/scheduler/job/733603#L2026
