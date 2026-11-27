Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795796110;
	b=qhPxgnrq7Zavh6gTZy2x9hVabeQhDL0yo9HtmjFOgwCmgN7U8IT08FJfe7CG160XxP5X
	 hzpoi11IZjPlNfaYifBKQjTnLEcVGy0hZAnYsPbIwCP9mUQxBnfBIGnnNDP3Lz3c5pYON
	 yLND30e0uOCXXZgs6y1zo5Vp9cx+KkUWSNHTHnYkmzHGGvOfTyTW/W/IVtHgxr0ySy+fr
	 x8xPxHPvAwSOrHkrW5OL/czwZXNiPGG+twTnl1Dl7xhJCR29KVSfmpphcXijdVbK6LZpi
	 D3Fxy1gHo7FXM9nhvQq+UqpScw3ZtWsqeejmX6PsFt1re2M2rCAZ33RaSOZirmNk4lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795796110;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:To:From:
	 Subject:Autocrypt:Organization:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=nvMp6gvf+w/LoGHtQGUQj8TsudVbG+jJlgq0waKhnXs=;
	b=nwaqLWlIT7HnEFhjUfIkWrEenFSY7Cap9FJ+oDbY9ixBok1soxGbEqkeWTIcBhd4yPdv
	 CkQKgi2QCiehVa4Hhd4CDIs92rAStQVBqXkpEJYHZg/fxth8AS2E1dhlS9Evp/HHiNpKw
	 1VlG2KtoX4NHeTj51ZDhEEbmYHR8rl3pNxPKj+7MkjbC1/rBJgWZohNeIV4qzjM5+acKy
	 DibeLQy6zijNu+nSD0h04mIP9z1bUSaIarhe1UR9jzE80ffWPYlSJldY928aoHpiuktNx
	 YWeFMl+t0UhZ5wjP0lPzw6wPHfvQo5RResRgLcISo2siaosIud/PsA0ZgL3tAMLQcpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nv8qhj6u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.133
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05DD7606A31F
	for <cti-tac@lists.linuxfoundation.org>; Fri, 27 Nov 2026 16:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nv8qhj6u
Received: from localhost (localhost [127.0.0.1])
	by smtp2.osuosl.org (Postfix) with ESMTP id A885F40593
	for <cti-tac@lists.linuxfoundation.org>; Fri, 27 Nov 2026 16:15:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -2.063
X-Spam-Level:
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SWrqTWjqM5tG for <cti-tac@lists.linuxfoundation.org>;
 Fri, 27 Nov 2026 16:15:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7B20740579
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795796108;
	b=it6YoVwaPgN5CpXYYq/Zgr7zl8Gvk9/CQTbvcSVnTSCGibBcRfIVLwpnyQMv97JjpNGU
	 ARGJ5IBino6VWwqNI5P4n2xg2K9YiQ07gWBbqcEsqWgbE0qBDbBtrZ+j3/IBO3zKURJ37
	 WBU23ZWqMnLSKanGcZ0rZPk0fr/A++xCPDaB3DVJF27XgeByKlWDCOHighiOPiiqrdwqp
	 a8S+7b/YA5I4laKMYUla4DhEBqpd7/KVEK3sc2QiBfQIHEgVncO4A7ZBY2aCs+NZZXqJw
	 eFDHN/YQgkN0EDuVstTwQAk4TFPdYOvSJelrk2aZtzOlpE+0OCWeqRJbM9cIXeP63sQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795796108;
	h=Received-SPF:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:To:From:Subject:Autocrypt:Organization:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=nvMp6gvf+w/LoGHtQGUQj8TsudVbG+jJlgq0waKhnXs=;
	b=tOQP2Bcb/R9PxfJSvQGON+LTLrnc4erIjeDqVlQ+5sLCGsYj7A2zVR1HVVSyeS/a30uF
	 1ccozCj9h5fotFK/tZ0WE//eb2Z25ubXYafejV3AHCx9Gqq53vzRzieE4FAfzFE/j8aTp
	 IzxsrHwQuOknYhGVLsi+uipgLty7t22DPaexxTIT6r1e1r0GAI/3czJtD2HXJlcFj58QV
	 fdgeih898teJzo4QVaJy/st+3zLzxTP1mwkrpvlDeMocjVE7OJYh0GDcWUAJgxcl56rIk
	 Geu9QhvHDPqSQXtJseq3rOcdCPCFB/2ChIsC/8pSRyzvKkr6Uqo0P8VN+ur13DR4yXQ==
ARC-Authentication-Results: i=1; smtp2.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nv8qhj6u;
	arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=carlos@redhat.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp2.osuosl.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nv8qhj6u
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by smtp2.osuosl.org (Postfix) with ESMTPS id 7B20740579
	for <cti-tac@lists.linuxfoundation.org>; Fri, 27 Nov 2026 16:15:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1795796102;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:autocrypt:autocrypt;
	bh=nvMp6gvf+w/LoGHtQGUQj8TsudVbG+jJlgq0waKhnXs=;
	b=Nv8qhj6uWDwiiBF02c5NaP5d5X8SM4D43B0Jj5DS28JxU7m88tMSwDnnb2bypyCybSi4rR
	ufFrHBBL/uAAAtpcHLB6W6J4XktSg3QpLoOhgodhpE1XdZ32WL/HLC/U38m8rnqyjGAs8F
	JkkA5gK6CyjUpvKJzyOW28CYSlSX03w=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-669-rH-xFmKTNg2iW_XOGnz0kw-1; Fri, 27 Nov 2026 16:15:00 +0000
X-MC-Unique: rH-xFmKTNg2iW_XOGnz0kw-1
X-Mimecast-MFC-AGG-ID: rH-xFmKTNg2iW_XOGnz0kw_1795796100
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92104826f9bso148485476d6.1
        for <cti-tac@lists.linuxfoundation.org>; Fri, 27 Nov 2026 08:15:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795796100; x=1796400900;
        h=content-transfer-encoding:content-type:organization:autocrypt
         :subject:from:to:content-language:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nvMp6gvf+w/LoGHtQGUQj8TsudVbG+jJlgq0waKhnXs=;
        b=lfRFp/Qre0X8lwKEeuDDmb/481bAvqlzBr0B3Bib6akqsub8bAsYO/SXTjGjH6CUdO
         q06fFzyRoZXSxijq+nX3/wgAmyyIczIdxYCTQ1Xxix97Pf+Wa4f4Wpf6LLofYtoJ4MsP
         fCWouuatvnaJ7qOsSMb5JYjEDChwLofzuaQGllQS839pecu+gQuSnCQFglPWAwKPQWxv
         S7SO8jcH2/hSkuOcC2hb1JsZhcxy6HoAIOnh3JGJ8i583axxu8Cj8d3wqeZFItx/pV8v
         zDgfVCwiKWe/UtNklMWqhzCi4UXQmXaL7cp2PH8Vehabw+FGqPmwe2meMxkXHT5VioiC
         xXSQ==
X-Gm-Message-State: APuU4Z+IAzAzUhEBQCuVzdNNqzJjSK4xEOLbjudsUBD82A/FwhouVdH5
	mdH/ZixLczRIFld5z/YuYzk+q/Nkaudr58sofRQmOAo9T7QjeE0e87riY9gkaCJHzmjPEATE72T
	VlFW4qotvKBAXLOfp4dUF9fSdTktbOqGHYCDsf+j34+yXZj+FSqm7K7nCgZ9JMYfVcCbiDCSWSV
	z5KEa64/32UzH5Qo+kVIXD8LUQkWclf72gV38dvpqzkVV/rw4/9mC8ng==
X-Gm-Gg: AZFdTZe16Z1PPVY4zXJ645LnMPU6foBeEovtS3xdUAMA8R6qfUOWIzYVT2t+1JHR2jY
	iVLhntYeFWcMfpmnYdVCCpQGXZm9dwDLiZAYhJgOezYITiTzRK9E1aaaYNW1WRbDGhOkhuPtLwO
	k0gf4J3uGTwp6TY53ZuLeC8oLdPbD7GiorcqPOTWETZb96+QyjfGSGZBXeveMrg7/1CcNq1L+ut
	DjKzV/hkNZAWsZtcnkQk50vB8i79vtND/JBrcA+sB55AVjFaZriX3u9T4aZQGsZYorEwgv5Hrg4
	1vHil1Wj8obq2VGTjp97NWo7FWRfFs8DCpSmWqJ2CIGu0lbkJg1ptMTuGUMNBTYZwdGWGMKGhZF
	Heo1FrifvjbXERg/yGynYvr4je68rkEpvZpHk3Ofb704beYrBqPMZAmuaqCOEUHcAX09FmwXEkN
	UMZyaUXQX/YgHqYolWwQ82FdC8xhjJplDNrt3S670hcJWkBiE5
X-Received: by 2002:a05:6214:62d1:20b0:90e:96a9:4c5d with SMTP id 6a1803df08f44-92134abf5bbmr356092756d6.15.1795796099668;
        Fri, 27 Nov 2026 08:14:59 -0800 (PST)
X-Received: by 2002:a05:6214:62d1:20b0:90e:96a9:4c5d with SMTP id 6a1803df08f44-92134abf5bbmr356092056d6.15.1795796098919;
        Fri, 27 Nov 2026 08:14:58 -0800 (PST)
Received: from [192.168.0.116] ([198.48.244.52])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b081csm217567266d6.7.2026.11.27.08.14.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 27 Nov 2026 08:14:57 -0800 (PST)
Message-ID: <7fda4740-7e64-49e1-b02c-d29ad5604578@redhat.com>
Date: Fri, 27 Nov 2026 11:14:56 -0500
X-Mailing-List: cti-tac@lists.linuxfoundation.org
List-Id: <cti-tac.lists.linuxfoundation.org>
List-Post: <mailto:cti-tac@lists.linuxfoundation.org>
List-Help: <mailto:cti-tac+help@lists.linuxfoundation.org>
List-Subscribe: <mailto:cti-tac+subscribe@lists.linuxfoundation.org>
List-Unsubscribe: <mailto:cti-tac+unsubscribe@lists.linuxfoundation.org>
List-Owner: <mailto:cti-tac+owner@lists.linuxfoundation.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: CTI TAC <cti-tac@lists.linuxfoundation.org>,
 Joseph Myers <josmyers@redhat.com>, Siddhesh Poyarekar
 <siddhesh@gotplt.org>, Sudakshina Das <Sudi.Das@arm.com>
From: Carlos O'Donell <carlos@redhat.com>
Subject: Please test the online read-only git pull mirror for glibc?
Autocrypt: addr=carlos@redhat.com; keydata=
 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
 hsfHTTi7JQ==
Organization: Red Hat, LLC.
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Y6w5eU4KoMzXDzFssRLw-euyMy8Cz2BrCRWbCPW5MVI_1795796100
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Joseph, Siddhesh, Sudi,

We have a read-only git pull mirror for glibc online:
https://git.glibc.coretoolchain.dev/glibc

It follows the RFC on DNS service naming [1]
It follows the RFC on horizontally scaled git pull mirrors [2].

It is a 4 node geodns git pull mirror with 1 spare.

Reports from NA (1 developer in Canada) indicate it is ~18% faster.
Reports from EU (1 developer in Germany) indicate it is ~49% faster.
Reports from APAC (2 developers in India) indicate it is between 28%-600% faster.

-- 
Cheers,
Carlos.

[1] https://inbox.sourceware.org/libc-alpha/8e167d49-86c5-45ba-841d-f9f74151d596@redhat.com/
[2] https://inbox.sourceware.org/libc-alpha/272e308a-a703-4824-b823-cd8e5266f00b@redhat.com/

