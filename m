Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337163;
	b=2wecVhDpQlK+1Vb/89YEBpE91tKouBuMgZWOIYZwYaXzX2rYnaoSwJqgZm/uBdQxKSR0
	 YzcX/NpQ8c4kw63MY4jxlRA3RCnqtYhnG8C2q5+AZJHlMsRHIKEov2HeIdEXHKI43ZuD6
	 xyiTW7UckOeHR5bMZhrkWSg5ECt4orlwUhkS/YVahjCMTuTKuJu/ZngJ/NYx4Wq2uymgv
	 glLEHvIW1Q6xfM4/pBpMlORKe44mPPKAWcsVBzv2GwAxO8p6a/s+geHykEN4tHYEYRN3V
	 ZtvZpjB3j9Sj7V5Buf/M8V7AFU3/vb4//imv9vyLGDsD3z6eNoqMfx+VftjmiDY6Lrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bICCRMHVkUfyle6Ck8JMF+WFLyc9xkDqwfETelTOcqw=;
	b=o1zgOSoavlRuczhaALecaLqT0meoBBAb54z8G1kubDQxlgUacc4JffeMKjexFjj7vHBJ
	 DbTg4orEIfg0qlLu/y2PG7K0UMovB9URVlvNBIUqQhz71g7kaYOgUenglffT0jMVD/L3q
	 DNwuhr8g5beC95actpR8eCRKq0u+zujVibwaOHoSpdPdSDD1xTxqupomKSNu+eoPBSNfT
	 P4TTAjBml26PXh0vFvc2XL7VX0T9QanNaplYtca4/uLRevLfmtgxrRRNLPqCQyhj/OZPW
	 ndeAbvn27e+4KSeH8UVIl/tu0EGp+3u6MUMBg6eTts0zgO7yma9JxX9VdrklhE8GquA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="TXY/dtrH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iNC5DACS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C8B4606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C8B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXY/dtrH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iNC5DACS
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFBamNS1749250
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:19:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bICCRMHVkUfyle6Ck8JMF+WF
	Lyc9xkDqwfETelTOcqw=; b=TXY/dtrH9b2KU3vPTGTFUcu1btr8ffyKiP3cRnKo
	fTx6IUwJac4NTWDtvqGgSUXx/Pq7/U+7NN9goU4zQTvGcLRJuvGoM6OTmPSPLFg2
	E0b5hWRXiMejudfqR2+/Wke+YpH1TxFcuprLy7S9kwu6JMe3D/DtnMqaSfpVTpn8
	cTYKKjZI0tLYKva3jX1my7rdz5E5syl4CmE5Bum28zkQu17snxSXYYFTLEkl80Ev
	8Z2fkiHRgogOMhSQoLI5AJfgWa13uurs3nSWrULhJ69z+37mBqLNNKY3dqlJhcxq
	fmQFuFDMukpz87H7JnL/Cig/kMK/zrTB+W9xEbarC3t4hQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1grc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:19:21 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso943517eec.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337161; x=1797941961; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bICCRMHVkUfyle6Ck8JMF+WFLyc9xkDqwfETelTOcqw=;
        b=iNC5DACSAjeKIqY7wkqn1Yi6pdUaPVHn162MYmOMCqNmHy3IeHpFrGImIW483DTsvU
         fj53RNlmceobvXZZsA3fiWPnJ1x4cCcOFcHkKxBOqJtZx/nH+ZuLAoitaMezXKLGoSg0
         wc4L8a6gC8FNTEZc/oMJ2btEk+Pcy/b+mxlL7viUCt9DxHiEl+YFeihZ3M+UHVqcv9n3
         R1a1dWD8dkBPwH6rejGGLDpDal5LF786SSV+jqfskBi88SQOUvCpmnNrJeTsilqyjSKA
         hcmCGrRF8eaESqS47/XKf7iGIzGGwkANSsG6BBEuCPVDkS6Fj/mLuAP1UxhL8iC2p0FE
         C/RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337161; x=1797941961;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bICCRMHVkUfyle6Ck8JMF+WFLyc9xkDqwfETelTOcqw=;
        b=PFmlhTn7eY7eZSYh0HPcEru3Wl01CYgS8RnGPHK/l2NClJtaccFdOrJv0pLflYOjJ/
         Maz7izRpG44DktKpSyx5kTG328ChMRi0HAm74JgVCQxh3aClABG3H9pe4yvi8o+7WOuI
         ThPzxJF895yks/iSzOuumx43cwF1FNwdnp29xkOyGK7k12TO22A1xrQCIt+FlfbI7xvc
         CbL69BR7KkZiVRw1cbHqkaLuPx0gWCLKzni+LdMftj5dnAn6VccIzfDrC3f4UKuCJ+5l
         KKCQGRRbHTsygXYLOsLDfHhNVho4D1k+mz3vHsktg3kFJa/8DF3KTJwW/Y0eE3hw0Q7D
         7hyA==
X-Forwarded-Encrypted: i=1; AL+hErEX+PJv9qEQfkfn1XSx4AwFEfnwyXZHNQN7TdW7KGLd3fml7SRQ1KvAZKdqqsydNP94K66qrwrct/wl@vger.kernel.org
X-Gm-Message-State: AB4q+uHU2QuSWQbYWdeB4lOpmCVR5V/YsPJH2LLvAOOktgCEX5Jrjj5D
	0ucSXeMgxJ3q4cKBqSuIav+1VQnHu7c1xVkpo9iz7VJabWDQu+xI4Mh+xg4E50fBCSmZpKj7WXA
	gAzrfKy2xGomH7Sg+JviyWY1ms8jIYiQv8bkyGcnhvZThYZ6Qet69RkluZQXV2pey
X-Gm-Gg: AZFdTZeXjbYGA5TknE3LTLdbVqgzgMl2pjZk/NplVBxJMXBq+5PkaQySGZSw52dAGfQ
	fECVM2tfxandFmpQWRA5emzmcKCc3kYdC7aOrK4flO+O8OqeJuQECedwvNSWUckZAKgIWbBU2aP
	NIewEW2AaiY/HAJG4RvjpxP7xYtJ63vNqrIKKp1zFH6hFl3BYmsVw7OtKW2Z1xsxhDmAbZlkl4O
	fqnXdqDY/GFAfoKmCaRdt547TlXJ8ZdYojAfArZTFFqGAQMffgr6oLdx9XK7BuYXs7SoMfJVn9o
	ZMn2TYvWQcRHTODGx4oQ7BIPFtIL91LgZXKRONTaOJE5/sXjBe6iqeiCag+GrNjnTchuwS8YGSu
	IqjAgaLspf6xHwKSrpCa+Y71hNndPciMidvK8KLzUJ0k2f7a1Zg3NpmKAONgKl47KhjJclFpLcy
	+BVwjrVeNg/QyW2BaZwnzP7NnrBw==
X-Received: by 2002:a05:7300:8c14:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a40a8cd38mr2378189eec.6.1797337160717;
        Tue, 15 Dec 2026 04:19:20 -0800 (PST)
X-Received: by 2002:a05:7300:8c14:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a40a8cd38mr2378131eec.6.1797337160001;
        Tue, 15 Dec 2026 04:19:20 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm4811818eec.13.2026.12.15.04.19.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:19:19 -0800 (PST)
Date: Tue, 15 Dec 2026 20:19:12 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Sridhar Kovuri <skovuri@qti.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, brgl@kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v3 3/4] arm64: dts: qcom: nord-rrd: Enable USB ports
Message-ID: <ayEwQDyMEHBOSlkZ@QCOM-aGQu4IUr3Y>
References: <20261013-nord-usb-dwc-dts-v3-0-bcaaf3faae24@oss.qualcomm.com>
 <20261013-nord-usb-dwc-dts-v3-3-bcaaf3faae24@oss.qualcomm.com>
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
In-Reply-To: <20261013-nord-usb-dwc-dts-v3-3-bcaaf3faae24@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX8dpJMMmQr5Hn
 ufSnYV/6h/b+09NkAaGYnQvlhRf69WHiS9kqmFsnJ6gTqebWFyCM2TwnubzqPkJHuIy2LCqxX5p
 6rb5HtGYwfKX27N+r7enlD3SF0Tr/Zc=
X-Proofpoint-GUID: wLJjXr0kgox4-_k1IY-CCoQaRM3iF3eX
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b21304a cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=6X-XgZg_yL9J1kcPQ_wA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX3BRHwaoHcg4D
 PvElQyi2TbdJfMBZPFAm22QmF8STp+nMWVjTR93EzN+PqYFj7Qnf/lxorwxUUazl4hVU3P2RiNZ
 2yTEW3ZasoTFeJl43kSxYKhIqnVwEc3v/SRioG0j2chE7TIgfPqCQLdR8MOTVXBsp2edDKTjj5Q
 6iuk+Fz+fFtc7ZpzYWTY9S2DRXB4M1F9ebjICjc/JCejzTg/kIe5ZCvlctroV3/SIeqGVL9aeBA
 054qOH+G/LxETzILOf0n6QD71UOllsMuYMXOt0idrrqOKwAcMndVdMMeq7VYhD49VGnBqPQYbYc
 8mAxfb8fL3hhPT7E3CKWLPW7Hcdt5+jBku973XCP+qT8cZqlJF2OnBl3II2OPRDn2Xs0YeG4QlC
 TwqlzQbapHfvOVCfnshEFpAHm8QWcq7G2lYve4fGpBIb3A2Du70NHgffdyQWx/+RqQewksXPYW/
 IXD0xx/wffSHyUqpdZA==
X-Proofpoint-ORIG-GUID: wLJjXr0kgox4-_k1IY-CCoQaRM3iF3eX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

+ Sridhar

On Tue, Oct 13, 2026 at 01:34:48PM +0200, Bartosz Golaszewski wrote:
> From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> 
> Describe the RRD USB topology. Enable i2c9 and add the two NXP PTN3222
> eUSB2 repeaters for USB_0 and USB_1, supplied from vreg_l3l_1p8 and a new
> fixed 3.3 V pre-regulator, and reset through pmau0102_i GPIOs 9 and 10.
> 
> Add the onsemi FUSB15201 Type-C controller at 0x50 with its interrupt and
> pinctrl state on pmau0102_i gpio8. Unlike RIDE, only port A of
> the controller is wired on this board, to USB_0, so a single
> usb-c-connector is described and port B is left out. USB_0 is configured
> for OTG with usb-role-switch and its HS and SS endpoints are linked to
> the dwc3 HS endpoint and the QMP combo PHY SS output.
> 
> USB_1 is a fixed host port feeding an on-board Genesys Logic GL3590 USB
> 3.1 hub. Add the HS and SS hub pair as children of USB_1, linked with
> peer-hub, with the HS half reset via TLMM GPIO 170 and the SS half
> additionally supplied by a fixed 1.2 V rail.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Hi Bartosz,

We found that only USB-C port 0 works on the new RRD board (v1.1), and
all other 3 ports behind GL3590 Hub are broken. Sridhar identified a fix
that is to drive GL3590 VBUS detect pin (GPIO 169) high explicitly.

	usb1-hub-vbus-det-hog {
		gpio-hog;
		gpios = <169 GPIO_ACTIVE_HIGH>;
		output-high;
		line-name = "usb1-hub-vbus-det";
	};

Could you fold the fix into v4?

Shawn
