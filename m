Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497518;
	b=e3TQOk8tPyxQeCKG5mzLwlHFV3sz8726/meDlMc9K734yM+1/71bSZQyPQss102PAyDl
	 2kNTZD0ypxMyav+aDYhyD7woUJgoN/51XkV5f+6tluFFmOGT/9ZB+m/19hdbPVlsBSR4v
	 xZ3XwJDWtTbZp5vN29TSYCe4pR2NsECPxd8CQfDK9dsCDaX4GuF+VBObBxoiRsAuJz/Fb
	 aHO3Wg9LK7meV0Dm541kB322ukXXsSgohk29cjpE7xIf3N7gg10gy2sxrKJs8JfcPXcsO
	 urZvaemSWdCWQ/tlJRWxpMXjqnw8psydvPmDNkHx8fwOmIoJ3gszyftFoY4nhopOFKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497518;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MU0mg9eulO3LIpArCENGqFytp9P2vN7fwXXr4xnCfY4=;
	b=ukAB6Go1KMouKjm3dIMYIcdxPG3COWtUC78ZwFeuSsyXObgjUitL1f7D9Wxdwge0kMea
	 YGyrVjbxdkQxQhK5eg3psnbv8n0BrYU3FYqdpSlw14RxzQZn3ifkpe1BPuK4CToGcDja+
	 s+qanXFl2LBVRxe6yYJMd0+5ClzJHdU72Cbfclm2PX2BqsolPye5oWqH9FSIV5J059Vzy
	 7r+YlJkHz/RqUZPCnHroUO6lznG+s65WJclTlbgi/DrC056g08LQlmO3S8xbCoa+JO3j2
	 zFD1tXB7c+O3T5HSCPXAXuNLonKP7mS3NR58wgbiD6kLMefjX9fEU40ltbl1qjbzC5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhpuIs3y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N4Jlod+Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE3B606A680
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE3B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhpuIs3y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N4Jlod+Y
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c6AV4071363
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:51:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MU0mg9eulO3LIpArCENGqFytp9P2vN7fwXXr4xnCfY4=; b=lhpuIs3yEDtq8zVU
	HbfU65OoQC6WjSTaM/W/Wfbqh9+3rXwCkJAZFnsDBBa4rgE/JysaBnaLurjjYluE
	yoMzJ5z3udHDONpx0tDMrSMUXO0hwfso0TMl8emKrK7OfFK6cdHfLOrzyAWm3UB4
	vRjQ2kRtTq3nYEE7CPrlEBRIJQk8aD+IzsmH1yp5Q2trpSM235nGGME/e3xpLin9
	8uWfClU9i+Su4T6dpnoPeiP4pfFc89PoRAFWhjfAs8x3T0rk5xlgIuwrvmI60S1X
	UORguzwsqC0I6g2O6pqhb2nAYleCZMBptCRwZZBRRva6A6bwMV/Jp+EExnIY3dAF
	cUVGlA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h45cm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:51:55 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so516011a91.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797497515; x=1798102315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MU0mg9eulO3LIpArCENGqFytp9P2vN7fwXXr4xnCfY4=;
        b=N4Jlod+Y3MkUcj3zpBnRG8zyZioAH9NGx7ZAxHGmP8Qmsk/w5bTdTxUjk+NAE2lsMS
         C2c05X6mpP7t5ov7xla0MJhX6hf5Z4xtWZngpT3RgvWs9kISJEMHkDPQDb6773wdw58b
         WL9g2L1C6Skj+bvVkB9rrG2/fSaxYFmOldjC0o//qVyS2q9b37NlYmdWoWJ0GSziZhv3
         iFpt66ul2FTO7asuwBIW7Ef3gyvO0/WUjVSt3M6hM4vvuMl/C2wXtDOXwftfatn9ALO9
         Q5J2ESNNrfbJyeA+62vgIPw08/00uGIA+PvRvzYV4Z2uZU+0ba+RhCrkYH4a3vu8DOm/
         R59Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497515; x=1798102315;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MU0mg9eulO3LIpArCENGqFytp9P2vN7fwXXr4xnCfY4=;
        b=KYBJZo6ngZJ2AJxSvap3VqUeXqKj/FtkkR1ghVsHhPQfgenb6i8rEfxIDxlzvHmeFp
         RJJvKrlaPtir5bjmR5ax0hvBuLgU+8CQXqgOR4xzz17KLXPIEZYxvb61FAdc0ntQhBrd
         TYR8fzMdUtvI6mBU3Va6Ca6BiRg2YTIAMcZccH1E2urmMTYuv3qKa0EkiTH8InXj2huS
         XAnSempEu8zxjVwohjyFWYlmW2Fd1Z6VRd+61+ZgBkUcrq56icmUQc7mbpY4Y0p1g+ZE
         cnWXGhwcXtWxmnid4Esfo3Z4xcCeJBgQ8MKS11Ih5SXCuCCZcuMzucRDtlpXNepFrTpp
         3oKg==
X-Forwarded-Encrypted: i=1; AL+hErGQ3sZQE9bTqWKV6w85DhlXlZx4nH29dTT9dk0QUrMIQFySx7QM/VU6BA/KhmridB7LKl1jmRmjP5tf@vger.kernel.org
X-Gm-Message-State: AB4q+uEZBxxVyaAZG4UXtZos3ixVfjlba+yL0PnfOZzUg2w6K39fbZC+
	TNNXfj1En5Dd+t5c7uZGBGaH5oXxqbte9XBwKs5cn7S1b+k0qA1M3PrRPqCSUSmq62ycdx/Gz9E
	NC+rc9XnzpE+bO85enjtBbLqLzi6xEIOs2h3Gw16Unztz7OdB5gYmekO+b/zqHxnK/Xgopi68
X-Gm-Gg: AZFdTZdZy/Wf1HYtKe4kUL3qui4O5VQD9B/TZPEJhkIjUrIUyxU8rWa5PIYwaWzGL7V
	DznhkYH01//+3zB0ZaYVGaipMG+UqoKyrBQaA6rDKDegn9VOGc4eJShs4qdji8x4ErOB0s2ApPI
	WhjohBX1+zBjixUbDdXEzU5R1+lVjb0P+ykn68HtDWyBZBLmdHQRwHorCDRuk/fiG3xV2Ke/rZl
	U+dsXkyst75C0CJiSQG5JckFfeRyzU4XggwBsy61bvQPnOPEp0zJgXSiqdnfLxwIbvmLBxzYxJn
	6AoHM5BQ4B104KwjvXcqCNbMn1Fw/tATccCEskIiX3651sWJuYpbA6L5US/i1MrUdXyfLVEeV+s
	ViElx8oE0h2AvWaA61Qk2u+ejY/sqhoy5slqGKpWKywqY2mycvaakPxCOI9wj+Ltn8qsWaGsYLI
	cRswp3FMs3Pz9gg0Nnpw==
X-Received: by 2002:a17:90b:4a8f:b0:3b9:a25:a2f7 with SMTP id 98e67ed59e1d1-3b970265ef8mr738929a91.38.1797497514570;
        Thu, 17 Dec 2026 00:51:54 -0800 (PST)
X-Received: by 2002:a17:90b:4a8f:b0:3b9:a25:a2f7 with SMTP id 98e67ed59e1d1-3b970265ef8mr738908a91.38.1797497514012;
        Thu, 17 Dec 2026 00:51:54 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c03asm7854998b3a.6.2026.12.17.00.51.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:51:53 -0800 (PST)
Message-ID: <7894943c-597a-4f9a-bac5-79a8893d0b70@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:21:48 +0530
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
Subject: Re: [PATCH RESEND 1/2] PCI: of: Correct pci_set_of_node() return
 value documentation
To: Xilin Wu <sophon@radxa.com>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Stephen Chen <stephen@radxa.com>, Junhao Xie <bigfoot@radxa.com>,
        Daniele Briguglio <hello@superkali.me>, dragon@radxa.com
References: <20261127-pci-of-disabled-bridges-v1-0-3bedcbe51cda@radxa.com>
 <20261127-pci-of-disabled-bridges-v1-1-3bedcbe51cda@radxa.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261127-pci-of-disabled-bridges-v1-1-3bedcbe51cda@radxa.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfXy7Pbz5DPk8Bz
 9AmHZR7ucgpvP3k42bi93dLcXz4WEkb0lQ3VznTeLto37ZryWVCZj2wtF2AQQ343lrQa5n923fc
 TEx+Co2VacwNv61RrDlZ5El8hTOSit/M1ldkTED+XgSiVqhxMSzv1vdmpR66gRgAPoVCL6B/NS1
 CKO7In2tC2Cl3ul4zb+nB4fREdVNv9Pwxte8dhfz56K4fzNm/J2Wk6YBV8PmPorVLau6SU6OXF7
 hs8JmJ4x/P6jS5a9wdDuMNsD/ElMI9Wf1E8onYWVzOyPLWTN0NzOwtCAVf1kOgPRPEqycHdzhqV
 XBAdsvK84X9GgrcGTIZT/lyvoFT+jjQhsiehxs7ePXthdUeWcCWpTeLBvC4IKZn9n0qggFiZgdv
 YnkQm7uFDoeuGq8H6UA+crgIOqAXYaTAXwQEAtZTk/yUuzJNwqC/NSudSyNPFtx5molvb0xJwry
 evc7oLcZA96ZJz+Fu3w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX1gnkvYZ3v3mL
 HgaJ23HhvI4h/Y4pGbOxQ0Kz8iGA5E4k1UE1Jvt/7uC5E29TPvk+pAZrRJxK4dhy2R9q7QTp5AO
 41VR1Z0cadUH1OgZHXw4lR9FoETHRiE=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b23a2ab cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=ksxQWNrZAAAA:8 a=EUspDBNiAAAA:8 a=zv_5qE797hUBxoToDSIA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-ORIG-GUID: Our0b3NdKgc6pLmg7-zUkrgAFkG5MqQq
X-Proofpoint-GUID: Our0b3NdKgc6pLmg7-zUkrgAFkG5MqQq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170035



On 11/27/2026 5:19 PM, Xilin Wu wrote:
> Commit 1a8c251cff20 ("PCI: move OF status = "disabled" detection to
> dev->match_driver") removed the availability check from pci_set_of_node().
> The function now returns 0 even when the device is disabled in the device
> tree, but its kernel-doc still says that it can return -ENODEV.
>
> Remove the stale -ENODEV description and use the kernel-doc Return:
> heading for the return value.
>
> Signed-off-by: Xilin Wu <sophon@radxa.com>

Tested-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

- Krishna Chaitanya.

> ---
>  drivers/pci/of.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pci/of.c b/drivers/pci/of.c
> index a51dff91b196..9e82c79be3d8 100644
> --- a/drivers/pci/of.c
> +++ b/drivers/pci/of.c
> @@ -24,8 +24,8 @@
>   * pci_set_of_node - Find and set device's DT device_node
>   * @dev: the PCI device structure to fill
>   *
> - * Returns 0 on success with of_node set or when no device is described in the
> - * DT. Returns -ENODEV if the device is present, but disabled in the DT.
> + * Return: 0 on success with of_node set or when no device is described in the
> + * DT.
>   */
>  int pci_set_of_node(struct pci_dev *dev)
>  {
>

