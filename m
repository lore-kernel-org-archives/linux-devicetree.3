Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346824;
	b=VreFpFPfpmZoU822oe+6mdNIs+mgIk3IQe8G+IgEHeR2RgrpnrEMEgSv+BFhtqLHQGss
	 G54jtCQmJ8nMyRoqhqGfwexAHrgQZ4fPBbyg3u3ZCSsiH1WB3A8ZAUO6KS6ykWUga1Afj
	 uwF8dehB9jRQ7MkUTPbFOqnLm2L10nmzsx2UDdLTCrXGGl33NbMCniCCXMMZlcw0f4UVp
	 7FayvZPAVFVHpsOEcH7iTRA6MG9EYrDAb0d5K8pTv5MYwwlaFhQVEK/Ew2D5bldhy2mhW
	 nktOE9/EnMMGLxG8qfbgiD6kX57JvIzRWBbafNumDgLL2YpSktdtHqMPm2fcHVfI6EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/JH9f63RieG+361HM8M8/6mkagPmWGny+Pn8pR8A9eg=;
	b=vppHMqXhKj7rNYbgcqv6C0Ksv6vTWzh201CmdxYjTioxDXwsAXUKEYx60hKxI9WPsER6
	 C++JN7WFHTMLnVEiGHe8fRQiN8CDfAb9X7k0i0xKlkg1dw7hlM9HS09X1xmdx5rfpOTJI
	 ER21RJnp9iUfjw2aWAbYQd2qSfZQPscGgUAxexlOm86jMNhkSOy5J2RbmRDE/rRr89xNK
	 MDo762qgfXT2anE0yx+T5MaXx1RzdNYm07nCYp8mUF11Q1X/koclg0hUfi0suohScMlsT
	 A04FjZD7elc45CeLyGcWA8l0BFo2AIDQQkTf8KNR9Og0g/+DN7z5bZ5BFWgTDKnt4ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MgCXedap;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HJFeSokr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE568606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE568606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MgCXedap;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HJFeSokr
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ZRx1263495
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:00:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/JH9f63RieG+361HM8M8/6mkagPmWGny+Pn8pR8A9eg=; b=MgCXedapw+gQR61f
	XYXIW8DeHo4uepISCNKKCwtGMvlBkROWZqcB8LGaf8VDiN0QRP5C61sGkUu8DMpP
	SV2XOlPJOa/+N6bT12t7n1kSWvT5XpIX9ok8sZNmW10NxwU4A9q8ndqaeetKQ8UH
	qzjDlLGvSrN0RNDPd1pfQd+HHV0StdmdoLobCFmS+QMiWpMowCp3Ub3By2PvsfSE
	RAl78OHdDnypsWtTDdfvgf1nDycTTpuwvAs8MjBXFiLwaj6n7JSi8DKSG82P6yDS
	jNkvX9dAYIAWyV2PVeB5M1IJQdyBbhsoe6xBARt+eUidG4HiQoa3DTna4qbZtSec
	PClxow==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf3daw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:00:22 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e009724a28so1035104b3a.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797346822; x=1797951622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/JH9f63RieG+361HM8M8/6mkagPmWGny+Pn8pR8A9eg=;
        b=HJFeSokrQg1QuSEwjNPL3OLK5YyjCg9KWhGoiCAj9dThJEENh+6JonGWCrfJKzC0rk
         FewRoKkOkH7M/bXrcpELmDzoGAj3UEqvhvfhgusK0iYBtE8zAKcRJTnQgpty6bh+8+n+
         v9tbDOD6BDfpBCe5p+VecEv6+wphu2EN143ZLFCzujUcYICGTe5EybKq7YfmkcOW52BG
         qCFK8bY3EKD0wvsjfpOL8mkbBI78BaZrxVQOHVR1TO8sPV2HPcFPR1fZXBGzxjlodFUq
         c6XUDwKKuRj9QYy6cbDIU7Imj9gqINxL9GrbdiLnj8gFKyJY+dD+PyjaXK1/+kFy8ual
         cGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346822; x=1797951622;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/JH9f63RieG+361HM8M8/6mkagPmWGny+Pn8pR8A9eg=;
        b=jWOqsDrGlC+C/luyfmqjYWFNKCvZNjBHcm3oWpWooc2TmikwrYGViEDQKe5NLI3WUt
         FxEcfGDKiZC4XH5fIwvGgE8HlUBsZwtkAHgahAhvWhV9MP8ory5D9kXmqdqhsb4TDpnS
         UKLOl1M97mwu/fgOgxqW3V2HgnObauU3HqfQiJLTCQg7wWJriAQgDRuxkki6f/UDAx3V
         3X2AOV9r83dOgIwTyLrLyDR1GhzzS/00gvrMEE64M2ByAlWZhYeXAkGhwsU3+PTHj4WU
         8XwVOUwnMBDoRQNekpd9qYlOXSxg0f5HGKOQnSLySxfZLv7h3TAStWVEywyILbwWLoF4
         kOCg==
X-Forwarded-Encrypted: i=1; AL+hErHf1y/UcTyyVORU3nHTKJZbX3TLsQgS7gKHLsU0mTGTYQ5bMEdk7fIAYhzkzM6mbOthsSN7CtRRapf3@vger.kernel.org
X-Gm-Message-State: AB4q+uENTGdmmvIKu3UrLwgU3diUWOGX7b33auJnv2vwLkWN7Cjv1imZ
	SmbCw7GDYcH/vF+eapFehibFhE9SvazJdiuKwnu4uPxfMsWk1VRwdjZYxkCEl0e30HLwRgxAaEd
	ylGkP8tFJgqz5v/fU7hJGlV4lXT/1KevXLl3RowYc9zG5nqrj/h9zumTheXUNmE12
X-Gm-Gg: AZFdTZcAo6oJaFnC4968D7/WSzc7scgLQLxIxZrRhz9ZIBCihvaieG4ATFGdGhkfXd5
	52lk/1fJkutKAjJRlK0/S3gbdY59Fl2EqJ9l+4/wbOZoHpeyp8FIQy4UAoNwlPd6jJGC9wylnZH
	Nxxb/syHucoM4391aeFGTIWWnl0qV08tm64owrPBgw6hNtD2j3YHi+zxzDWkpeGjZGv8rxUpcXo
	FQDJ+4DLsBBibxH6STL6FLKvl2VOxAWtYdYzuk+7WR2Ipjaz819CeenrOxOqx2VuZzqAajdqUdp
	8OIq25kd6Kfk4p9TnK55nDHL8K72nYkDHuZAOHbt2ihaltk7LufNKdgxK53Oq4YsLcnrGt7BvX7
	H4v3y70d0VmcUO2Ak/89WMyczIoREfmwUlFUPuAxB0uSxqy4y6I8XjlzsYtGjizYziY31/hiVio
	AlPCaY3aM=
X-Received: by 2002:a17:90a:d887:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b8ea0019a8mr8288172a91.26.1797346822161;
        Tue, 15 Dec 2026 07:00:22 -0800 (PST)
X-Received: by 2002:a17:90a:d887:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b8ea0019a8mr8287936a91.26.1797346820065;
        Tue, 15 Dec 2026 07:00:20 -0800 (PST)
Received: from [10.218.37.21] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc445sm4627496a91.14.2026.12.15.07.00.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:00:19 -0800 (PST)
Message-ID: <7f3d7b5f-e081-47d0-9b53-e9d13dc46d21@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:30:12 +0530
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
Subject: Re: [PATCH v5 0/3] Add Qualcomm SPEL powercap driver
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
 <ax5K6IAd_gZAVVxU@hekasnap.home.hekalab.eu>
 <d8006251-f784-4a4f-af8d-1a2cb2de83e2@oss.qualcomm.com>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <d8006251-f784-4a4f-af8d-1a2cb2de83e2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b215606 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=IEurI69qOcMI4rfJk6cA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: 6TA0gYstpIl3jEORrBQcpsbAps35ko9Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX+BWl8oQsxH1N
 NkBL9uipRJtt8+vXUzSl2G95mKjKKrSrnGBWMePQZWX9RtpH1aMtiUSJtA17ENZ2EzaqDUdlDY0
 j95LZ2isjS+35Ub72Ad7VzRr2xg3ZrswleytKEOXy+mVzTU0nG1k8Uzq5n32Y3IyS19KlsrV39+
 T+/Yn7vBEbcOYXI7nre/yBWuXiy1WpYNxBzbUzWKsLbkyqP3/YvPlFBlQyeEEViA5LJLAT0NTZc
 24ZTwsILdhvNOkIpfGNywIHBlCpf/gNgLJpynMmenUyo8BGmHEmnWamBA1jaX+pxDfsignB/rnm
 8Lw+9asaawCEzaJhRiW/1QfVqJaalsTT5fma49sEVuR4lXj5pJAFR1JX1vk5AM54mkfEKqHxH7J
 uKqmGZQf2QJW2moXuglSFRQTTGFmrdNTEuf0RrY/2IlIXqhUnHrKIYyURuB0UFpfxN9JU9cxNC8
 LwCNxHMRRe1WcAm0Zvg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX3N3cJnsANhm3
 k3aUNC2VlrztzxtW0S/qwKw6F6uvzp6chrH5Zxbm4bRW0uq1Rq3xzxggZ0PPQi6ugUSjQS8m57I
 D99xb9k+6jabP997fKDXS002zfquL4Q=
X-Proofpoint-ORIG-GUID: 6TA0gYstpIl3jEORrBQcpsbAps35ko9Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150059


Hi

On 12/15/2026 4:46 PM, Daniel Lezcano wrote:
> 
> Hi Troels,
> 
> Le 13/12/2026 à 08:57, Troels Vognbjerg a écrit :
>> On Fri, Dec 11, 2026 at 19:48:46 +0530, Manaf Meethalavalappu 
>> Pallikunhi wrote:
>>> This patch series introduces support for Qualcomm's SPEL (SoC Power
>>> and Electrical Limits) hardware, which provides power monitoring and
>>> limiting capabilities for various power domains in Qualcomm SoCs.
>>>
>>> The SPEL hardware enables:
>>> - Real-time energy consumption monitoring across multiple power domains
>>> - Hardware-enforced power limits with configurable time windows
>>> - Support for up to 4 power limits (PL1-PL4) per domain
>>> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
>>>
>>> The driver integrates with the Linux powercap framework, exposing SPEL
>>> capabilities through standard sysfs interfaces. This allows userspace
>>> applications and thermal management daemons to monitor energy 
>>> consumption
>>> and configure power limits for optimal power/performance balance.
>>>
>>> This series is based on top of the powercap hierarchy patchset [1], 
>>> which
>>> is already part of linux-next.
>>>
>>> [1] https://lore.kernel.org/all/ 
>>> cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
>>>
>>> Signed-off-by: Manaf Meethalavalappu Pallikunhi 
>>> <manaf.pallikunhi@oss.qualcomm.com>
>>
>> Hi,
>> I was trying out this patch set on Asus Zenbook A16 laptop (UX3607OA - 
>> Glymur) and the
>> wlan power readings seems high to me.
>> What is covered by the "wlan" power zone?
>> Are the numbers I am seeing expected?
>>
>> Measurements  and calculations:
>>     # for d in /sys/class/powercap/qcom-spel:*; do printf "%s - %s - 
>> %d \n" \
>>     "$(cat $d/name)" "$(date +%s.%N)" "$(cat $d/energy_uj)"; done
>>     sys - 1797146497.399841265 - 1574556640
>>     soc - 1797146497.403290791 - 416479492
>>     cl0 - 1797146497.406641410 - 38297851
>>     cl1 - 1797146497.409338061 - 128548828
>>     cl2 - 1797146497.412391228 - 144178710
>>     igpu - 1797146497.415738461 - 13119140
>>     nsp - 1797146497.418881837 - 475585
>>     infra - 1797146497.422992987 - 86732421
>>     mmcx - 1797146497.425857661 - 5271484
>>     dram - 1797146497.429378074 - 55445312
>>     wlan - 1797146497.432394156 - 836980468
>>     mdm - 1797146497.435532064 - 0
>>     dgpu - 1797146497.439200864 - 0
>>     # for d in /sys/class/powercap/qcom-spel:*; do printf "%s - %s - 
>> %d \n" "$(cat $d/name)" \
>>     "$(date +%s.%N)" "$(cat $d/energy_uj)"; done
>>     sys - 1797146508.899871381 - 1931773437
>>     soc - 1797146508.902295060 - 527566406
>>     cl0 - 1797146508.904701186 - 40932617
>>     cl1 - 1797146508.907538777 - 171462890
>>     cl2 - 1797146508.909714640 - 188040039
>>     igpu - 1797146508.912117120 - 16180664
>>     nsp - 1797146508.914704291 - 475585
>>     infra - 1797146508.917318285 - 104117187
>>     mmcx - 1797146508.919815611 - 6354492
>>     dram - 1797146508.921845378 - 68367187
>>     wlan - 1797146508.923840874 - 1009947265
>>     mdm - 1797146508.926073561 - 0
>>     dgpu - 1797146508.928714065 - 0
>>
>> Time delta for wlan readings: 11.491 s
>> Energy delta (uJ) for wlan: 172966797uJ = 172.966797 J
>> Effect: 172.966797 J / 11.491 s = 15W.
>> Wifi card: Qualcomm Technologies, Inc QCC2072 Wi-Fi 7(802.11be) 320MHz 
>> [FastConnect C7700] (rev 01)
> 
> Actually, the 'wlan' label is misleading because it is a legacy from the 
> hardware documentation where the register reading the power of this line 
> is called 'wlan' but it is not the wlan only but also more M.2 devices, 
> 3v3 connected devices, or anything a SoC integrator wants to connect to.
> 
> TBH, I don't like this name given its multi-purpose, I suggest to drop 
> 'wlan', 'mdm' and 'dgpu'. Keep 'soc' which is 100% correct regarding 
> what is measures and its purpose vs the powercap framework.
> 
> Let's add the other nodes after clarifying their purpose in a separate 
> series while having the base for the SoC power capping.

ACK, I will update powercap zones as mentioned in V6.

Thanks,
Manaf

