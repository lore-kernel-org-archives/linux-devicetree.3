Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071803;
	b=Pc/lgYYQNE2o+X7/gGqAigPUuTH4ZY3YQkSitNeenjfxrI9htXC6w/8kZbHXg2pxtdqy
	 CWK+pRWexXJ/jXygj0QKn0k20b46cFcbWb0VViRLTlb9JbKZTut1VbrsAj0UcQj9Re4zT
	 jQOcbr8YeuYY46baVFYV+K7uxTNtD69TqkFhIlDG9yve9EY8U3WHGbb7jALKmiOdOqBOm
	 HOz261BVM+v+r+dfLEh8rZH33Wt63CLxRKA92sI4BDQS9L4SG2OxpNUSBD/WVsEEnZiyU
	 1Vv/QOk0veldEF+S0JPRcvWFplmO2spMtanRrkYlW+3RhfwASS/Ltyudf4HbmFCycCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071803;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Message-ID:Date:
	 MIME-Version:User-Agent:Reply-To:Subject:To:Cc:References:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=QLiO3EvJ3PtbsA74/99wbOIsOzn6f0k8iqfDcxhhOU4=;
	b=FBU5kfYPlId3YrwA8Jy9m2ZBLa4G3/n1pdJFbbeJLwQ9PChaMp6MvqI3GvVcipT2NS19
	 hv1SU15/A3lvYU1mQEkv4cEEHutKwyaoLDpAO7cpTmUqv1Wo+sqZnY9MGdxEJUo3MVQFg
	 g7VAua5tIxD2rtzdkQ6H5fK/sfBjII1YqPAe2zk6g4XE7efCa+Fh/ofEX6kMnaCtBcdsr
	 cDY97ZRVaokZweKveHB4wo/Ss+lcpfjd3itWXecOlF5h/36/z5HKQ/m89pDY+gRPR/zUq
	 sJz+jFA6F/PQTb2IAsP18sTlzNfXmn19yT1kGO8GYK1Fjg5Dpf2a/VVLvUqRNKiNxqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2575606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2575606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: esmtpgz11t1797071757tc96d4961
X-QQ-Originating-IP: OzBAZtWw3gXVJ7YsDCoXs1W01pTULQCTJXRA5phj8sU=
Received: from [127.0.0.1] ( [180.159.160.209])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 12 Dec 2026 18:35:54 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16286496657125143798
EX-QQ-RecipientCnt: 13
Message-ID: <A7CA155581B3CC4D+0279f51d-31ac-4ef7-8195-a044bb8a6970@radxa.com>
Date: Sat, 12 Dec 2026 18:35:54 +0800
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
Reply-To: sophon@radxa.com
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a:
 Align reserved-memory with latest firmware map
To: Shigeaki Asai <asai.6265@gmail.com>
Cc: andersson@kernel.org, konradybcio@kernel.org,
 konrad.dybcio@oss.qualcomm.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, dmitry.baryshkov@oss.qualcomm.com, abelvesa@kernel.org,
 dragon@radxa.com, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
References: <20261211-dragon-q6a-feat-fixes-v2-10-213d08b9c7df@radxa.com>
 <20261212074524.3544285-1-asai.6265@gmail.com>
From: Xilin Wu <sophon@radxa.com>
Organization: Radxa Computer (Shenzhen) Co., Ltd
In-Reply-To: <20261212074524.3544285-1-asai.6265@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: NvGGTAUhB2iW6bvMeqOtz7km06C7p5oDVUCGhgwvpHZ+T6zIWOez9K2w
	5WGKOt6Gvfoo9giQF04rpff6wIfSNu/ERpbFhKY48yr/iDB6xGnzw3TiokT22mc62cFwSVc
	YrOtgWcdZnklrjmz6bseosLCr+CCDf4gGUHryRtcue8K29SqcPRE2lcjIiU2tGZfJvOpm2A
	Pz/DOPh/vUQVK0MWX31iLylQ7xybCDXxj5CcED4hg4CnUnP//VBa5K9oo6d9zEWhkj4uryI
	LK+a2z369anejTVDC/ESNTAV1gyZ+nd31sa+p8r8KbBfWY4UY7strZWSnUr7hCX7uwXXsk2
	AOg3kf/c7aUpn+qhgGdOA4thOFHABAlW5rKohctLexUr39PXH3YNFTu8nnhVKEaDInFyOMH
	REQ8Y5kIWk2XnjzirTNku4y+4hcuQK0mKI+wRj+LD5auayUNsygeAJC4COC0LGKPwzrJ49X
	HDitMk/WwdDQAsNC1sSmN+kXOpO4wCd/zsws1hDMhgA+o0AAGAPUUZ9u+OLO5y7gh2gLmFX
	lKX2sr5S4Wlanvrp8ejpmVkkwjZiQ9ljG6WBDsk78y0rXDTm/juKdgDdKdXa1H3RknDrN+f
	rewSx3YTD/9VYPmOe3qgnrcJcVCyRWcRWiObBxmqkNeGEqbM/JfGTQ0aiiCAWilw44v1rzJ
	WVX099IIZrGmt1EcHoitxbu7Mmz0i1aEVmItLr5ti0QCk2d60+S0pRFh6TDUn8OtCHEVVr4
	iHcA/+KP0K0cnE3BeE774DRWLMCJ9AXuFBmKqpTWXcDnaLwu32rXUeBEXwTj7QNBXFJZuPQ
	AK2F3UNvLUMZEcPnYPdbRPynE2KOCeydMBGPW/ClfodwYcWCMikjHqkfRXluWn3FaSlJ/5r
	ld0vI2AAMXNFgHd7ioU7YBagv3h8hhvLrRJJ5xdgR1JQww1LEeY8jkErqbXFsD2pN8YaReS
	/S5Rok6kpCra5tKaiTe2qtGfQFRwfu+cnAM9MeaTcXMenjEv3pHw11DKjyL5q7nw4wxQE89
	yOxSBTvL9P8kMt2agXqSEdhsG2vR3kU+s357zOvw==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

On 12/12/2026 3:45 PM, Shigeaki Asai wrote:
>> -		video_mem: video@88e00000 {
>> -			reg = <0x0 0x88e00000 0x0 0x700000>;
> ...
>> +		video_mem: video@8fe00000 {
>> +			reg = <0x0 0x8fe00000 0x0 0x500000>;
> 
> This patch reduced video_mem from 7 MB to 5 MB.
> The iris Gen2 firmware (vpu20_p1_gen2_s6.mbn) requires 7 MB; since this
> is no longer available, the process fails with the error
> "firmware download failed -22."
> 
> If the Gen2 file is present, the system does not fall back to the Gen1
> version.
> 
> Removing the Gen2 file allowed iris to boot using the Gen1 firmware
> (vpu20_p1.mbn, 5 MB).
> 
> I tested the above three points on a Radxa Dragon Q6A (QCS6490) with
> Kodi on a 7.4-rc6 kernel with this patch series and the linux-firmware
> 20261124 version files.
> 
> The problem was investigated with the help of Claude (AI).

Yes you're right. I will fix it in v3. Thanks for testing and feedback!

-- 
Best regards,
Xilin Wu <sophon@radxa.com>
