Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038620;
	b=hw46xyMu9QOl13LOQI08/aUD4P+1BCW/Kkpx6K1CUpHyEv+0jN8Tv65U2rsPwPixJFFt
	 6y5p9qRD/JqJcdzMcQblGcPt5O0igKX6SHx1UbIxt5OmOnCqqmrGALZx7lZXzohRZ0Iox
	 8jzJRsYBnHnjWuw3D1aCehDjXJEPzcWukFJW+Y0n5xjz+XLDkfmZayH7KUxron8sHYL7q
	 pC+TH05DJ2Bohb4uxwfW/ihsAScRi6gerr48Zm7eKG8m/QXtmGPn7OymIaFP7zp8Ydgz7
	 Bd6z8rIcWSj7DbMqJ2i7OeARBjfW6ayN53Tny0ivh1iIHSKqLfwLE6NfEyMUjVPhQ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VDdMKWdOVMvbxWXpvGR+CB8QB4zxEcrDU4P2NfVaTwU=;
	b=MZ8ob0N+z1qbWi9Ec/N0ghp0lpzO3HaWElc279TRzlKXGluBYi9JuReGOhCm25YK93xD
	 5mhaXNr7EsIeHyz8WN6JeCv2ToLfjH9MEPez2v83yY8fJeg3H1yfT2OaUVvYhYWskCKZE
	 5qWP8QjlNyMvn2ezabqknuS/OIxKeLFlcb5XzIMcDe+plz0rW/xFC+jLD8DvXKRD74oic
	 umMVahrYXHLdQ62PzYrIYqQrTCfVoRLrXreikU8SHt56Fzmh3c5zwjXTDLBsS8kKEqDVf
	 1azEoRhiloiz8pmX/c+ty9nNRLxwxnhwfpXpfogMfKdBbRDWEWdiIF6gV28C4Kp3Kog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKIKjD3M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gl0GpRb8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE1AD606A686
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE1AD606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKIKjD3M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gl0GpRb8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VAvU367304
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:36:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VDdMKWdOVMvbxWXpvGR+CB8QB4zxEcrDU4P2NfVaTwU=; b=YKIKjD3MkjLu4pDT
	CoQ8fNMDIBP/bVwhmLaYKdkiJp7kRjx7hznXpR5tH/+zlfFch1q8W3PvNaoiX/6b
	DwMHnufemkbLrpzBz35iDKIS+SwnZf2bgyWtA8LFq6dxBec9058pmEuNQwAYl+4D
	LI2zkz6L2enGs1rfTeidqyYHTLl3P5KqR7iGbYnDr4Usw9B5fnRAg+6vWp/lwHq2
	AUC79EIYJFCw6OPz1Rht955nbHP8tkND7Lk7HIo2M1LrF4DuP0lYyEYh7fENPTe5
	S2MPBZzEPeA7EDgqhCHbD9n/twTPOuW2h9+GePMeeoKgLPWBvdwW4PNs0NJt7HFf
	rswjqg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1swsu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:36:58 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92134a35ec9so10710496d6.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796038618; x=1796643418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VDdMKWdOVMvbxWXpvGR+CB8QB4zxEcrDU4P2NfVaTwU=;
        b=gl0GpRb85oFDcgRFWRAFkQs16JByksuGWfnEIe0NiC31Y/y+ML/qHx4/KVIKAdWUMY
         CMJpVb5lyF6QtzigubEDjFlMgWfV0j018qF2Zi/QsUWfp33nc2ebX1F0/jBzj7p5fu/6
         LX6vQRFHBJ1Mqci8Ckfn4uxy8tZRrbA3XJT+k8PMYdD4yBxvzlths32gc2uxSHciYVN+
         bcGlTakVu6R8ZQ2y5DxXy6/0Ps9VFB3KjleA76+iJB2yKA7B/8Wgw8VlWnETEjLX+UEg
         mH8EQgiSZgiCSkSZJaZziLMqB8QUmzzlTIQDvp1oK7U1hKmSHvYXUiCbuYfclz7CxQIp
         NmVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038618; x=1796643418;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDdMKWdOVMvbxWXpvGR+CB8QB4zxEcrDU4P2NfVaTwU=;
        b=aAv+E/QMAaab3XFfVcJTe9NB7/72FWFJeOrKlxqnRXmci6SSygbooAUhdNtXYMtHq0
         gAMmMbaMzpHWLG3O3W+4HWI6PBbcTD1B82iVqA0JTx/GeqwavG1zYGBiip0Pg5xo33RV
         brC4G9dljeIxhn7c3yMG3YacdkFspiWXJ3Tt2S83FuskrhrE2ALeclaze1CWI+r1H5LQ
         ukcfKTVDJK/bYsDdQCRaHOpPQ8L0Q5stiQb0QzcX0/l2TpDF+rHmcu1nW+hc00suNt3d
         W+zXuC4ErARKMKmI5Xk/d3Cuu1WwQV/G+OwCCEPi//OpG4zieyVW3blHGwVh5xyX/X8k
         IJAQ==
X-Forwarded-Encrypted: i=1; AL+hErFDEIHgBgRZRAq+6ktfz2viFe4NPwGCHJaFC46MKU6+LmeFK1Z7Veu1qwqosdx1+vsCM9HOFz1T2KM7@vger.kernel.org
X-Gm-Message-State: APuU4Z+QVgxsgXGWQ20VfdlmMSgetFkAQRpD5+bsrWbNzmHRFh4t9VmZ
	O0fYk7jX1t2DkZu7vuGTXlVi3raTy6M3D1+7xJyoWuEnBVI8XBA15T4lZmvNQiKziGSKQiiK6qX
	s6Y4QQLeCpFls6unvv6Yh4aeQ2JieZVl+X4GaFUnBGvkffVvbbNrr6F2QMn19/olf
X-Gm-Gg: AZFdTZcil08oTfXEhnbVT9B4WW0h8mQjNcBSHbjVcjeDTsE2KcVMxWDickuy4sYsheh
	aJ95shOfxr5wrh0BTBHmHPGs8w0JFI1as2ICFivUYNNotyi7zAJ5Reuqsw/9P7FB/sQ5SDAVhiX
	fxqv/GneLoY6LZ0jQKVBPJbCgj0W8Yah2vx167IbshD+6iPCsdOZIRl5SBYbu9ss/2cFoZWBlWD
	P4RS6+KJNG0AzggyE4l69qtm9fD59qIUbcOduapFZCRCox46BAVo6yVWhDq0cDkmxydMNG9gtnl
	ulc6/0lYUhlc3p50hLTSdvir1LBVJrvnNIJfN3yeGC1mnnlNwotegepsQ7uZxVYhAclTGsO9HvE
	/1eHbV/I3IohmLG0HjDG87xiyYX495vZgpIx3gfnlbsnmnvnFaZIw4Y6n/axknjS+RERhyeg=
X-Received: by 2002:a05:620a:864c:20b0:949:728b:51f with SMTP id af79cd13be357-949bab797a6mr5580342885a.6.1796038618244;
        Mon, 30 Nov 2026 03:36:58 -0800 (PST)
X-Received: by 2002:a05:620a:864c:20b0:949:728b:51f with SMTP id af79cd13be357-949bab797a6mr5580338885a.6.1796038617800;
        Mon, 30 Nov 2026 03:36:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1151066366b.73.2026.11.30.03.36.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:36:57 -0800 (PST)
Message-ID: <0741693b-10fb-48b5-ae0f-8df45b66019b@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:36:54 +0100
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
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: lemans: Add LeMans Draco EVK
 board
To: Gopikishan Thawre <gopikishan.thawre@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Anuj Tripathi <anuj.tripathi@oss.qualcomm.com>,
        Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>,
        Karthik S <karthik.s@oss.qualcomm.com>
References: <20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883@oss.qualcomm.com>
 <20261123-lemans-draco-final-changes-bringup-v4-3-dbfc15cd0883@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261123-lemans-draco-final-changes-bringup-v4-3-dbfc15cd0883@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d5fda cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=b-ZlFl6x7f7n35tazmcA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: ySowgmbqXaUr3IRGsPVcO2PIZHuLguP4
X-Proofpoint-GUID: ySowgmbqXaUr3IRGsPVcO2PIZHuLguP4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX1L/M9idmv8yg
 ADJpYFADpwUXV0CmoQ0WP7eOM77B9ShDySqPRsEiv7LNM5I48/NMH1kkGbdZzIv+SGCIE01OE4k
 hSWuYzgZfZclozvDpaqS1hm7YZRsr1TWrdDjogITS9231+RWlWtBxCTOqTQuQG3dNVe+ti/1bvd
 bnnM+OmYF1pgEduwCTKSQp5ffbkztbC0zAWvEOO450CaoaMR7cUV6cPKBpgQ+sCoV0J+6SgNHo/
 Vegy2k/Uptyl3grr4peOO0kqywDEkroZ4AfU+wC2I0s1AkGMczocgXaY4vzKFVycoIp0jQX3Lmb
 inBDy4zxFuoij8wLeSmortt4Mpw44VnG0yLPwJEQTNzVSXucB6GGVEWBQmazP3liXnThNn9ADMN
 H8FRtir7SxBPZNus302yyMxYJz09hlRxn53rPrx0C2dfFGUHO6ibP+BvGP50DiFzDHwW0OmmsUt
 HrB9nOGB6uHzv3t8IGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX9H7DkEI8tvF0
 bUxQMetWs4SfcYNaLmxFakcQepjs1BWKeDL4SM5YbvIf75wnOVXe2+kYqnowg4jcmUTEE7tSCvE
 eBqYFlFesD0LR0tbUjmeynb12Rm7JOc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300046

On 11/23/26 11:53 AM, Gopikishan Thawre wrote:
> Add the device tree for the LeMans Draco EVK platform which combines
> the LeMans Draco EVK SoM and Draco carrier board.
> 
> This device tree adds board-specific peripheral configuration on top
> of the SoM, including:
> 
> - I2C GPIO expanders (TCA6416/PCA9534) on i2c2 and i2c18
> - EEPROM with MAC address nvmem layout on i2c18
> - Native DisplayPort output (DP0-DP3)
> - Dual Ethernet (ethernet0/ethernet1) with HSGMII PHY over SerDes
> - ST33HTPM TPM over SPI16
> - AMC6821 fan controller on i2c4
> - PCIe0 (connects to NTN3 switch) and PCIe1 (routable to x4 slot
>   or M.2 M-key depending on dip switch configuration)
> - M.2 E-key connectivity slot with always-on 3.3V supply, PCIe and
>   UART graph connections for Wi-Fi/BT via pwrseq-pcie-m2
> - Audio playback and capture via max98091 codec (Tertiary MI2S) and
>   VA macro for DMIC capture

Sashiko has a number of valid concerns

https://sashiko.dev/#/patchset/20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883%40oss.qualcomm.com

On top of  that:

[...]

> +&tlmm {
> +
> +	dp2_hot_plug_det: dp2-hot-plug-det-state {

nit: stray line above

> +		pins = "gpio104";
> +		function = "edp2_hot";
> +		bias-disable;
> +	};
> +
> +	dp3_hot_plug_det: dp3-hot-plug-det-state {
> +		pins = "gpio103";

Please re-sort the TLMM subnodes by their pin index

Konrad
